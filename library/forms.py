from django import forms
from django.contrib.auth.forms import UserCreationForm
from django.contrib.auth.models import User

from .models import Book, Category


class StyledFormMixin:
    """Apply consistent CSS classes to every widget on the form."""

    def _style_fields(self):
        for field in self.fields.values():
            w = field.widget
            if isinstance(w, forms.CheckboxInput):
                w.attrs.setdefault("class", "checkbox")
            elif isinstance(w, forms.Select):
                w.attrs.setdefault("class", "input select")
            elif isinstance(w, forms.FileInput):
                w.attrs.setdefault("class", "input file")
            else:
                w.attrs.setdefault("class", "input")


class RegisterForm(StyledFormMixin, UserCreationForm):
    first_name = forms.CharField(max_length=30)
    last_name = forms.CharField(max_length=30)
    email = forms.EmailField()

    class Meta:
        model = User
        fields = ("username", "first_name", "last_name", "email")

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self._style_fields()

    def clean_email(self):
        email = self.cleaned_data["email"].lower()
        if User.objects.filter(email__iexact=email).exists():
            raise forms.ValidationError("An account with this email already exists.")
        return email


class BookForm(StyledFormMixin, forms.ModelForm):
    class Meta:
        model = Book
        fields = [
            "title", "author", "isbn", "category", "publisher", "published_year",
            "edition", "pages", "language", "total_copies", "description", "cover",
        ]
        widgets = {"description": forms.Textarea(attrs={"rows": 4})}

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self._style_fields()

    def clean_total_copies(self):
        total = self.cleaned_data["total_copies"]
        if self.instance.pk:
            on_loan = self.instance.borrows.filter(returned_on__isnull=True).count()
            if total < on_loan:
                raise forms.ValidationError(
                    f"{on_loan} copies are currently on loan — the total can't go below that."
                )
        return total


class CategoryForm(StyledFormMixin, forms.ModelForm):
    class Meta:
        model = Category
        fields = ["name", "description"]
        widgets = {"description": forms.Textarea(attrs={"rows": 2})}

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self._style_fields()
