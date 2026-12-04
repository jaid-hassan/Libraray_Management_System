import uuid

from django.conf import settings
from django.contrib.auth.models import User
from django.db import models
from django.urls import reverse
from django.utils import timezone


def _setting(name, default):
    return getattr(settings, name, default)


def default_membership_id():
    return f"LIB-{uuid.uuid4().hex[:6].upper()}"


class Category(models.Model):
    """A shelf/genre that groups books."""

    name = models.CharField(max_length=100, unique=True)
    description = models.TextField(blank=True)

    class Meta:
        verbose_name_plural = "Categories"
        ordering = ["name"]

    def __str__(self):
        return self.name


class Book(models.Model):
    """A title held by the library."""

    category = models.ForeignKey(
        Category, on_delete=models.SET_NULL, null=True, blank=True, related_name="books"
    )
    title = models.CharField(max_length=255)
    author = models.CharField(max_length=255)
    isbn = models.CharField("ISBN", max_length=17, unique=True)
    publisher = models.CharField(max_length=255, blank=True)
    published_year = models.PositiveIntegerField(null=True, blank=True)
    edition = models.CharField(max_length=50, blank=True)
    pages = models.PositiveIntegerField(null=True, blank=True)
    language = models.CharField(max_length=50, default="English")
    description = models.TextField(blank=True)
    cover = models.ImageField(upload_to="covers/", blank=True, null=True)

    total_copies = models.PositiveIntegerField(default=1)
    available_copies = models.PositiveIntegerField(default=1)

    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["title"]

    def __str__(self):
        return f"{self.title} — {self.author}"

    def get_absolute_url(self):
        return reverse("library:book_detail", args=[self.pk])

    @property
    def is_available(self):
        return self.available_copies > 0


class MemberProfile(models.Model):
    """Extra information attached to a library member account."""

    user = models.OneToOneField(User, on_delete=models.CASCADE, related_name="profile")
    membership_id = models.CharField(
        max_length=20, unique=True, default=default_membership_id, editable=False
    )
    phone = models.CharField(max_length=20, blank=True)
    address = models.TextField(blank=True)

    def __str__(self):
        return f"{self.user.get_full_name() or self.user.username} ({self.membership_id})"


class BorrowRecord(models.Model):
    """One loan of one book to one member."""

    book = models.ForeignKey(Book, on_delete=models.CASCADE, related_name="borrows")
    member = models.ForeignKey(User, on_delete=models.CASCADE, related_name="borrows")

    issued_on = models.DateTimeField(auto_now_add=True)
    due_date = models.DateField()
    returned_on = models.DateField(null=True, blank=True)

    fine_amount = models.DecimalField(max_digits=8, decimal_places=2, default=0)
    fine_paid = models.BooleanField(default=False)

    class Meta:
        ordering = ["-issued_on"]
        indexes = [
            models.Index(fields=["returned_on"]),
            models.Index(fields=["due_date"]),
        ]

    def __str__(self):
        return f"{self.member.username} → {self.book.title}"

    # -- status helpers -----------------------------------------------------
    @property
    def is_returned(self):
        return self.returned_on is not None

    @property
    def is_overdue(self):
        return self.returned_on is None and self.due_date < timezone.localdate()

    @property
    def days_overdue(self):
        end = self.returned_on or timezone.localdate()
        return max(0, (end - self.due_date).days)

    @property
    def days_left(self):
        if self.is_returned:
            return 0
        return (self.due_date - timezone.localdate()).days

    @property
    def current_fine(self):
        """Fine accrued so far (active loan) or the final fine (returned)."""
        if self.is_returned:
            return self.fine_amount
        return _setting("FINE_PER_DAY", 10) * self.days_overdue

    # -- actions ------------------------------------------------------------
    def mark_returned(self, on=None):
        """Close the loan: restock the copy and assess the fine."""
        if self.is_returned:
            return self.fine_amount
        on = on or timezone.localdate()
        self.returned_on = on
        late = (on - self.due_date).days
        self.fine_amount = _setting("FINE_PER_DAY", 10) * late if late > 0 else 0
        if self.fine_amount == 0:
            self.fine_paid = True  # nothing to pay
        self.save(update_fields=["returned_on", "fine_amount", "fine_paid"])
        self.book.available_copies = models.F("available_copies") + 1
        self.book.save(update_fields=["available_copies"])
        return self.fine_amount
