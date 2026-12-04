from django.contrib import admin

from .models import Book, BorrowRecord, Category, MemberProfile

admin.site.site_header = "Library Management System"
admin.site.site_title = "LMS Admin"
admin.site.index_title = "Catalogue administration"


@admin.register(Category)
class CategoryAdmin(admin.ModelAdmin):
    list_display = ("name", "book_count")
    search_fields = ("name",)

    @admin.display(description="Books")
    def book_count(self, obj):
        return obj.books.count()


@admin.register(Book)
class BookAdmin(admin.ModelAdmin):
    list_display = ("title", "author", "category", "published_year", "total_copies",
                    "available_copies", "is_available")
    list_filter = ("category", "language")
    search_fields = ("title", "author", "isbn")
    readonly_fields = ("created_at",)


@admin.register(MemberProfile)
class MemberProfileAdmin(admin.ModelAdmin):
    list_display = ("membership_id", "user", "phone")
    search_fields = ("membership_id", "user__username", "user__first_name",
                     "user__last_name")
    readonly_fields = ("membership_id",)


@admin.register(BorrowRecord)
class BorrowRecordAdmin(admin.ModelAdmin):
    list_display = ("book", "member", "issued_on", "due_date", "returned_on",
                    "fine_amount", "fine_paid")
    list_filter = ("fine_paid",)
    search_fields = ("book__title", "member__username")
    date_hierarchy = "issued_on"
