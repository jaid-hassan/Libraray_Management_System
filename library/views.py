import datetime

from django.conf import settings
from django.contrib import messages
from django.contrib.auth import login
from django.contrib.auth.decorators import login_required, user_passes_test
from django.contrib.auth.models import User
from django.core.paginator import Paginator
from django.db import transaction
from django.db.models import Count, Q, Sum
from django.shortcuts import get_object_or_404, redirect, render
from django.utils import timezone
from django.views.decorators.http import require_POST

from .forms import BookForm, CategoryForm, RegisterForm
from .models import Book, BorrowRecord, Category

LOAN_DAYS = getattr(settings, "LOAN_PERIOD_DAYS", 14)
MAX_LOANS = getattr(settings, "MAX_ACTIVE_LOANS", 3)


def staff_required(view_func):
    check = user_passes_test(
        lambda u: u.is_authenticated and u.is_active and u.is_staff,
        login_url="login",
    )
    return check(view_func)


# ---------------------------------------------------------------------------
# Public pages
# ---------------------------------------------------------------------------
def index(request):
    latest_books = Book.objects.select_related("category").annotate(
        borrow_count=Count("borrows")
    ).order_by("-created_at")[:6]
    popular_books = Book.objects.select_related("category").annotate(
        borrow_count=Count("borrows")
    ).order_by("-borrow_count", "title")[:6]
    stats = {
        "titles": Book.objects.count(),
        "copies": Book.objects.aggregate(s=Sum("total_copies"))["s"] or 0,
        "members": User.objects.filter(is_staff=False).count(),
        "categories": Category.objects.count(),
    }
    categories = Category.objects.annotate(book_count=Count("books"))[:10]
    return render(request, "library/index.html", {
        "latest_books": latest_books,
        "popular_books": popular_books,
        "stats": stats,
        "categories": categories,
    })


def catalog(request):
    books = Book.objects.select_related("category").annotate(
        borrow_count=Count("borrows")
    )
    q = request.GET.get("q", "").strip()
    if q:
        books = books.filter(
            Q(title__icontains=q) | Q(author__icontains=q) | Q(isbn__icontains=q)
        )
    cat = request.GET.get("category", "").strip()
    category = Category.objects.filter(pk=cat).first() if cat else None
    if category:
        books = books.filter(category=category)
    available_only = request.GET.get("available") == "1"
    if available_only:
        books = books.filter(available_copies__gt=0)

    sort = request.GET.get("sort", "title")
    ordering = {
        "title": "title",
        "newest": "-created_at",
        "popular": "-borrow_count",
        "year": "-published_year",
    }
    books = books.order_by(ordering.get(sort, "title"))

    paginator = Paginator(books, 12)
    page_obj = paginator.get_page(request.GET.get("page"))

    params = request.GET.copy()
    params.pop("page", None)

    return render(request, "library/catalog.html", {
        "page_obj": page_obj,
        "categories": Category.objects.annotate(book_count=Count("books")),
        "q": q,
        "cat": cat,
        "category": category,
        "sort": sort,
        "available_only": available_only,
        "query_string": params.urlencode(),
    })


def book_detail(request, pk):
    book = get_object_or_404(Book.objects.select_related("category"), pk=pk)
    active_record = None
    user_loans = 0
    if request.user.is_authenticated:
        user_borrows = request.user.borrows.filter(returned_on__isnull=True)
        user_loans = user_borrows.count()
        active_record = user_borrows.filter(book=book).first()
    related = Book.objects.filter(category__isnull=False, category=book.category)
    related = related.exclude(pk=pk).annotate(borrow_count=Count("borrows"))[:4]
    return render(request, "library/book_detail.html", {
        "book": book,
        "active_record": active_record,
        "already_borrowed": active_record is not None,
        "at_limit": user_loans >= MAX_LOANS,
        "loan_days": LOAN_DAYS,
        "max_loans": MAX_LOANS,
        "related": related,
    })


def about(request):
    return render(request, "library/about.html")


# ---------------------------------------------------------------------------
# Member area
# ---------------------------------------------------------------------------
def register(request):
    if request.user.is_authenticated:
        return redirect("library:dashboard")
    form = RegisterForm(request.POST or None)
    if request.method == "POST" and form.is_valid():
        user = form.save()
        login(request, user)
        messages.success(
            request,
            f"Welcome to the library, {user.first_name or user.username}! "
            "Your membership is active.",
        )
        return redirect("library:dashboard")
    return render(request, "library/register.html", {"form": form})


@login_required
def dashboard(request):
    if request.user.is_staff:
        return redirect("library:staff")
    user = request.user
    active_loans = user.borrows.filter(returned_on__isnull=True).select_related(
        "book", "book__category"
    ).order_by("due_date")
    history = user.borrows.filter(returned_on__isnull=False).select_related(
        "book"
    ).order_by("-returned_on")[:10]
    unpaid_total = user.borrows.filter(
        fine_amount__gt=0, fine_paid=False
    ).aggregate(s=Sum("fine_amount"))["s"] or 0
    stats = {
        "active": active_loans.count(),
        "overdue": sum(1 for r in active_loans if r.is_overdue),
        "unpaid": unpaid_total,
    }
    return render(request, "library/dashboard.html", {
        "active_loans": active_loans,
        "history": history,
        "stats": stats,
        "max_loans": MAX_LOANS,
    })


@login_required
@require_POST
def borrow_book(request, pk):
    with transaction.atomic():
        book = get_object_or_404(Book.objects.select_for_update(), pk=pk)
        user = request.user
        user_borrows = user.borrows.filter(returned_on__isnull=True)

        if not book.is_available:
            messages.error(request, f'"{book.title}" is not available right now.')
        elif user_borrows.filter(book=book).exists():
            messages.warning(request, f'You already have "{book.title}" on loan.')
        elif user_borrows.count() >= MAX_LOANS:
            messages.error(
                request,
                f"You've reached the {MAX_LOANS}-book borrowing limit. "
                "Return a book first.",
            )
        else:
            due = timezone.localdate() + datetime.timedelta(days=LOAN_DAYS)
            BorrowRecord.objects.create(book=book, member=user, due_date=due)
            book.available_copies -= 1
            book.save(update_fields=["available_copies"])
            messages.success(
                request,
                f'You borrowed "{book.title}". '
                f'Please return it by {due:%d %b %Y}.',
            )
    return redirect(book)


@login_required
@require_POST
def return_book(request, pk):
    record = get_object_or_404(
        BorrowRecord, pk=pk, member=request.user, returned_on__isnull=True
    )
    fine = record.mark_returned()
    if fine and fine > 0:
        messages.warning(
            request,
            f'"{record.book.title}" was returned {record.days_overdue} '
            f'day(s) late — a fine of ৳{fine:,.0f} has been added to your account.',
        )
    else:
        messages.success(
            request, f'"{record.book.title}" returned on time. Thank you!'
        )
    return redirect("library:dashboard")


# ---------------------------------------------------------------------------
# Librarian (staff) area
# ---------------------------------------------------------------------------
@staff_required
def staff_overview(request):
    today = timezone.localdate()
    active_loans = BorrowRecord.objects.filter(returned_on__isnull=True)
    stats = {
        "titles": Book.objects.count(),
        "copies": Book.objects.aggregate(s=Sum("total_copies"))["s"] or 0,
        "on_loan": active_loans.count(),
        "overdue": active_loans.filter(due_date__lt=today).count(),
        "members": User.objects.filter(is_staff=False).count(),
        "fines_due": BorrowRecord.objects.filter(
            fine_amount__gt=0, fine_paid=False
        ).aggregate(s=Sum("fine_amount"))["s"] or 0,
    }
    recent = BorrowRecord.objects.select_related(
        "book", "member"
    ).order_by("-issued_on")[:8]
    overdue_loans = active_loans.select_related(
        "book", "member"
    ).filter(due_date__lt=today).order_by("due_date")[:8]

    top_books = []
    qs = Book.objects.annotate(n=Count("borrows")).order_by("-n", "title")[:5]
    max_n = qs[0].n if qs and qs[0].n else 0
    for b in qs:
        top_books.append({
            "title": b.title, "author": b.author, "n": b.n,
            "pct": round(b.n / max_n * 100) if max_n else 0,
        })

    return render(request, "library/staff/overview.html", {
        "stats": stats, "recent": recent, "overdue_loans": overdue_loans,
        "top_books": top_books, "active": "overview",
    })


@staff_required
def staff_books(request):
    books = Book.objects.select_related("category").annotate(
        loans_active=Count("borrows", filter=Q(borrows__returned_on__isnull=True))
    )
    q = request.GET.get("q", "").strip()
    if q:
        books = books.filter(
            Q(title__icontains=q) | Q(author__icontains=q) | Q(isbn__icontains=q)
        )
    books = books.order_by("title")
    paginator = Paginator(books, 15)
    page_obj = paginator.get_page(request.GET.get("page"))
    return render(request, "library/staff/books.html", {
        "page_obj": page_obj, "q": q, "active": "books",
    })


@staff_required
def staff_book_add(request):
    form = BookForm(request.POST or None, request.FILES or None)
    if request.method == "POST" and form.is_valid():
        book = form.save(commit=False)
        book.available_copies = book.total_copies
        book.save()
        messages.success(request, f'"{book.title}" was added to the catalogue.')
        return redirect("library:staff_books")
    return render(request, "library/staff/book_form.html", {
        "form": form, "is_edit": False, "active": "books",
    })


@staff_required
def staff_book_edit(request, pk):
    book = get_object_or_404(Book, pk=pk)
    form = BookForm(request.POST or None, request.FILES or None, instance=book)
    if request.method == "POST" and form.is_valid():
        book = form.save(commit=False)
        on_loan = book.borrows.filter(returned_on__isnull=True).count()
        book.available_copies = max(0, book.total_copies - on_loan)
        book.save()
        messages.success(request, f'"{book.title}" was updated.')
        return redirect("library:staff_books")
    return render(request, "library/staff/book_form.html", {
        "form": form, "is_edit": True, "book": book, "active": "books",
    })


@staff_required
def staff_book_delete(request, pk):
    book = get_object_or_404(Book, pk=pk)
    if request.method == "POST":
        title = book.title
        book.delete()
        messages.success(request, f'"{title}" was removed from the catalogue.')
        return redirect("library:staff_books")
    return render(request, "library/staff/book_delete.html", {
        "book": book, "active": "books",
    })


@staff_required
def staff_categories(request):
    form = CategoryForm(request.POST or None)
    if request.method == "POST" and form.is_valid():
        category = form.save()
        messages.success(request, f'Category "{category.name}" was added.')
        return redirect("library:staff_categories")
    categories = Category.objects.annotate(book_count=Count("books"))
    return render(request, "library/staff/categories.html", {
        "form": form, "categories": categories, "active": "categories",
    })


@staff_required
@require_POST
def staff_category_delete(request, pk):
    category = get_object_or_404(Category, pk=pk)
    name = category.name
    category.delete()  # books keep existing — their category is set to NULL
    messages.info(request, f'Category "{name}" was deleted; its books are now uncategorised.')
    return redirect("library:staff_categories")


@staff_required
def staff_members(request):
    members = User.objects.filter(is_staff=False).select_related(
        "profile"
    ).order_by("username")
    q = request.GET.get("q", "").strip()
    if q:
        members = members.filter(
            Q(username__icontains=q) | Q(first_name__icontains=q)
            | Q(last_name__icontains=q) | Q(email__icontains=q)
            | Q(profile__membership_id__icontains=q)
        )
    members = list(members)
    for m in members:
        m.loans_out = m.borrows.filter(returned_on__isnull=True).count()
        m.fines_due = m.borrows.filter(
            fine_amount__gt=0, fine_paid=False
        ).aggregate(s=Sum("fine_amount"))["s"] or 0
    return render(request, "library/staff/members.html", {
        "members": members, "q": q, "active": "members",
    })


@staff_required
def staff_loans(request):
    loans = BorrowRecord.objects.filter(returned_on__isnull=True).select_related(
        "book", "member"
    ).order_by("due_date")
    show = request.GET.get("show", "")
    if show == "overdue":
        loans = loans.filter(due_date__lt=timezone.localdate())
    return render(request, "library/staff/loans.html", {
        "loans": loans, "show": show, "active": "loans",
    })


@staff_required
@require_POST
def staff_return_book(request, pk):
    record = get_object_or_404(BorrowRecord, pk=pk, returned_on__isnull=True)
    fine = record.mark_returned()
    if fine and fine > 0:
        messages.warning(
            request,
            f'"{record.book.title}" returned by {record.member.username} '
            f'{record.days_overdue} day(s) late — fine of ৳{fine:,.0f} recorded.',
        )
    else:
        messages.success(
            request, f'"{record.book.title}" returned by {record.member.username}.'
        )
    return redirect("library:staff_loans")


@staff_required
def staff_history(request):
    records = BorrowRecord.objects.filter(returned_on__isnull=False).select_related(
        "book", "member"
    ).order_by("-returned_on", "-issued_on")
    unpaid_only = request.GET.get("unpaid") == "1"
    if unpaid_only:
        records = records.filter(fine_amount__gt=0, fine_paid=False)
    paginator = Paginator(records, 15)
    page_obj = paginator.get_page(request.GET.get("page"))
    return render(request, "library/staff/history.html", {
        "page_obj": page_obj, "unpaid_only": unpaid_only, "active": "history",
    })


@staff_required
@require_POST
def staff_fine_paid(request, pk):
    record = get_object_or_404(BorrowRecord, pk=pk, fine_paid=False)
    record.fine_paid = True
    record.save(update_fields=["fine_paid"])
    messages.success(
        request,
        f'Fine of ৳{record.fine_amount:,.0f} for "{record.book.title}" marked as paid.',
    )
    return redirect("library:staff_history")
