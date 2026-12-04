from django.urls import path

from . import views

app_name = "library"

urlpatterns = [
    # Public
    path("", views.index, name="index"),
    path("catalog/", views.catalog, name="catalog"),
    path("book/<int:pk>/", views.book_detail, name="book_detail"),
    path("about/", views.about, name="about"),
    path("register/", views.register, name="register"),

    # Member actions
    path("book/<int:pk>/borrow/", views.borrow_book, name="book_borrow"),
    path("return/<int:pk>/", views.return_book, name="book_return"),
    path("dashboard/", views.dashboard, name="dashboard"),

    # Librarian panel
    path("staff/", views.staff_overview, name="staff"),
    path("staff/books/", views.staff_books, name="staff_books"),
    path("staff/books/add/", views.staff_book_add, name="staff_book_add"),
    path("staff/books/<int:pk>/edit/", views.staff_book_edit, name="staff_book_edit"),
    path("staff/books/<int:pk>/delete/", views.staff_book_delete, name="staff_book_delete"),
    path("staff/categories/", views.staff_categories, name="staff_categories"),
    path("staff/categories/<int:pk>/delete/", views.staff_category_delete, name="staff_category_delete"),
    path("staff/members/", views.staff_members, name="staff_members"),
    path("staff/loans/", views.staff_loans, name="staff_loans"),
    path("staff/loans/<int:pk>/return/", views.staff_return_book, name="staff_return"),
    path("staff/history/", views.staff_history, name="staff_history"),
    path("staff/fines/<int:pk>/paid/", views.staff_fine_paid, name="staff_fine_paid"),
]
