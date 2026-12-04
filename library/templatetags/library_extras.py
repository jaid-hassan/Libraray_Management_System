import hashlib

from django import template

register = template.Library()


@register.filter
def cover_style(seed):
    """Deterministic two-tone gradient used as a generated book cover."""
    h = int(hashlib.md5(str(seed).encode()).hexdigest(), 16) % 360
    h2 = (h + 35) % 360
    return (
        f"linear-gradient(160deg, hsl({h}, 42%, 37%) 0%, "
        f"hsl({h2}, 48%, 21%) 100%)"
    )


@register.filter
def initials(text):
    """First letters of the first two words — used on generated covers."""
    words = [w for w in str(text).split() if w]
    if not words:
        return "?"
    return "".join(w[0] for w in words[:2]).upper()


@register.filter
def first_char(text):
    text = str(text).strip()
    return text[0].upper() if text else "?"


@register.filter
def taka(amount):
    try:
        return f"৳{float(amount):,.0f}"
    except (TypeError, ValueError):
        return "৳0"
