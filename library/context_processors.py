from django.conf import settings

from .models import Category


def global_context(request):
    """Values available in every template (business rules, nav categories)."""
    return {
        "nav_categories": Category.objects.all()[:10],
        "LOAN_PERIOD_DAYS": getattr(settings, "LOAN_PERIOD_DAYS", 14),
        "MAX_ACTIVE_LOANS": getattr(settings, "MAX_ACTIVE_LOANS", 3),
        "FINE_PER_DAY": getattr(settings, "FINE_PER_DAY", 10),
    }
