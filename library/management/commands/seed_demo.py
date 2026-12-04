"""Seed the database with demo categories, books, users and loans.

Usage:
    python manage.py seed_demo            # load demo data (skips if present)
    python manage.py seed_demo --flush    # wipe library data and reload
"""
import datetime

from django.contrib.auth.models import User
from django.core.management.base import BaseCommand
from django.utils import timezone

from library.models import Book, BorrowRecord, Category

CATEGORIES = {
    "Fiction": "Classic and contemporary literary fiction.",
    "Science Fiction": "Journeys to the future, space and beyond.",
    "Fantasy": "Magic, myth and imagined worlds.",
    "Mystery & Thriller": "Whodunits, detectives and page-turning suspense.",
    "History": "People and events that shaped our world.",
    "Science & Technology": "Big ideas explained clearly.",
    "Programming": "Software craft, code and computer science.",
    "Business": "Money, markets and management.",
    "Self Development": "Habits, thinking and personal growth.",
    "Poetry": "Verse from every corner of the world.",
    "Bangladeshi Literature": "Beloved works of Bengali letters.",
    "Children": "Stories for the youngest readers.",
}

# (title, author, isbn, category, publisher, year, pages, copies, description)
BOOKS = [
    ("The Great Gatsby", "F. Scott Fitzgerald", "9780743273565", "Fiction",
     "Scribner", 1925, 180, 5,
     "Jay Gatsby's glittering parties hide a tragedy of love and the American Dream. Fitzgerald's portrait of the Jazz Age remains one of the great American novels."),
    ("1984", "George Orwell", "9780451524935", "Science Fiction",
     "Secker & Warburg", 1949, 328, 4,
     "Winston Smith lives under the watchful eye of Big Brother in Oceania. Orwell's chilling vision of totalitarianism coined 'thoughtcrime' and 'doublethink'."),
    ("To Kill a Mockingbird", "Harper Lee", "9780061120084", "Fiction",
     "J.B. Lippincott & Co.", 1960, 281, 4,
     "Through the eyes of Scout Finch, a small Alabama town confronts racial injustice as her father Atticus defends an innocent Black man in court."),
    ("Pride and Prejudice", "Jane Austen", "9781503290563", "Fiction",
     "T. Egerton", 1813, 432, 3,
     "Elizabeth Bennet spars with the proud Mr Darcy in Austen's sparkling comedy of manners, marriage and misjudgment in Regency England."),
    ("The Alchemist", "Paulo Coelho", "9780062315007", "Fiction",
     "HarperOne", 1988, 208, 4,
     "Santiago, an Andalusian shepherd, travels to Egypt in search of treasure and discovers his Personal Legend in Coelho's beloved fable about following your dreams."),
    ("The Hobbit", "J.R.R. Tolkien", "9780547928227", "Fantasy",
     "George Allen & Unwin", 1937, 310, 5,
     "Bilbo Baggins is swept from his cosy hole into a quest with thirteen dwarves and a wizard to reclaim treasure from the dragon Smaug."),
    ("Harry Potter and the Sorcerer's Stone", "J.K. Rowling", "9780590353427", "Fantasy",
     "Scholastic", 1997, 309, 4,
     "An orphaned boy discovers he is a wizard and enters Hogwarts, where friendship, courage and a hidden stone await. The book that started it all."),
    ("The Da Vinci Code", "Dan Brown", "9780307474278", "Mystery & Thriller",
     "Doubleday", 2003, 454, 3,
     "A murder in the Louvre sends symbologist Robert Langdon on a breathless trail through codes, secret societies and an ancient mystery."),
    ("Murder on the Orient Express", "Agatha Christie", "9780062693662", "Mystery & Thriller",
     "Collins Crime Club", 1934, 256, 3,
     "Snowbound aboard the Orient Express, Hercule Poirot must solve a stunning murder in Christie's most ingenious and famous puzzle."),
    ("Sapiens: A Brief History of Humankind", "Yuval Noah Harari", "9780062316097", "History",
     "Harper", 2011, 443, 4,
     "How did an insignificant ape come to rule the planet? Harari sweeps through 70,000 years of human history, from cognitive revolution to capitalism."),
    ("A Brief History of Time", "Stephen Hawking", "9780553380163", "Science & Technology",
     "Bantam", 1988, 256, 3,
     "From the Big Bang to black holes, Hawking makes the deepest questions of cosmology — where did the universe come from, and will it end? — accessible to all."),
    ("A Short History of Nearly Everything", "Bill Bryson", "9780767908184", "Science & Technology",
     "Broadway Books", 2003, 544, 3,
     "Bryson's witty quest to understand science takes readers from atoms to galaxies through the stories of the people who figured it all out."),
    ("Clean Code", "Robert C. Martin", "9780132350884", "Programming",
     "Prentice Hall", 2008, 464, 3,
     "Uncle Bob's handbook of agile software craftsmanship — how to write code that is readable, maintainable and a pleasure to work with."),
    ("The Pragmatic Programmer", "Andrew Hunt & David Thomas", "9780135957059", "Programming",
     "Addison-Wesley", 1999, 352, 2,
     "Timeless, practical advice for developers: DRY, orthogonality, tracer bullets and the broken-window theory of software quality."),
    ("Python Crash Course", "Eric Matthes", "9781593279288", "Programming",
     "No Starch Press", 2019, 544, 3,
     "A fast-paced, hands-on introduction to Python programming with exercises and real projects — from games to data visualisation."),
    ("Atomic Habits", "James Clear", "9780735211292", "Self Development",
     "Avery", 2018, 320, 4,
     "Tiny changes, remarkable results. Clear shows how small habits compound into extraordinary outcomes, with a practical system for building good ones."),
    ("Rich Dad Poor Dad", "Robert T. Kiyosaki", "9781612680194", "Business",
     "Plata Publishing", 1997, 336, 2,
     "Two fathers, two mindsets about money. Kiyosaki's bestseller challenges how we think about assets, liabilities and financial education."),
    ("Gitanjali", "Rabindranath Tagore", "9788175993059", "Poetry",
     "Manik Bandopadhyay", 1910, 157, 3,
     "Tagore's luminous song offerings, in his own English translation, earned him the 1913 Nobel Prize in Literature — the first for a non-European."),
    ("Shesher Kobita", "Rabindranath Tagore", "9788175251948", "Bangladeshi Literature",
     "Indian Associated Publishing", 1929, 208, 2,
     "Tagore's lyrical 'Farewell Song' — a witty, melancholy romance between Amit Ray and Labanya that meditates on love, poetry and convention."),
    ("Pather Panchali", "Bibhutibhushan Bandyopadhyay", "9788172153822", "Bangladeshi Literature",
     "Ranjan Prakashalaya", 1929, 288, 2,
     "The 'Song of the Road' — Apu and Durga's childhood in a rural Bengali village, a tender classic later immortalised in Satyajit Ray's film."),
    ("Nondito Noroke", "Humayun Ahmed", "9789840045722", "Bangladeshi Literature",
     "Annya Prakash", 1972, 140, 3,
     "Humayun Ahmed's debut novel — a gentle yet piercing story of a middle-class Dhaka family living in the shadow of a daughter lost to mental illness."),
    ("The Little Prince", "Antoine de Saint-Exupéry", "9780156012195", "Children",
     "Reynal & Hitchcock", 1943, 96, 4,
     "A stranded pilot meets a prince from a tiny asteroid who teaches him what is essential is invisible to the eye. A fable for children and grown-ups alike."),
]

USERS = [
    # (username, password, first, last, email, is_staff, is_superuser, phone, address)
    ("admin", "admin123", "Library", "Admin", "admin@openshelf.local", True, True,
     "01700-000001", "Central Library, Dhaka"),
    ("reader", "reader123", "Ayesha", "Karim", "ayesha@example.com", False, False,
     "01711-234567", "House 12, Road 5, Dhanmondi, Dhaka"),
    ("sadia", "sadia1234", "Sadia", "Islam", "sadia@example.com", False, False,
     "01812-345678", "Flat 4B, Uttara Sector 7, Dhaka"),
    ("tanvir", "tanvir1234", "Tanvir", "Hasan", "tanvir@example.com", False, False,
     "01913-456789", "Block C, Mirpur 10, Dhaka"),
]


class Command(BaseCommand):
    help = "Load demo data (categories, books, users and loans)."

    def add_arguments(self, parser):
        parser.add_argument(
            "--flush", action="store_true",
            help="Delete existing library data (books, categories, demo users) first.",
        )

    def handle(self, *args, **options):
        if options["flush"]:
            BorrowRecord.objects.all().delete()
            Book.objects.all().delete()
            Category.objects.all().delete()
            User.objects.filter(username__in=[u[0] for u in USERS]).delete()
            self.stdout.write("Existing library data deleted.")

        if Book.objects.exists():
            self.stdout.write(self.style.WARNING(
                "Demo data already present — skipping. Use --flush to reload."
            ))
            return

        today = timezone.localdate()
        loan_days = 14

        # ---- categories & books ------------------------------------------
        cats = {}
        for name, desc in CATEGORIES.items():
            cats[name] = Category.objects.create(name=name, description=desc)

        books = {}
        active_titles = {  # books that will have an active loan seeded
            "Clean Code", "1984", "The Hobbit", "Nondito Noroke",
        }
        for (title, author, isbn, cat, pub, year, pages, copies, desc) in BOOKS:
            on_loan = 1 if title in active_titles else 0
            books[title] = Book.objects.create(
                category=cats[cat], title=title, author=author, isbn=isbn,
                publisher=pub, published_year=year, pages=pages,
                total_copies=copies, available_copies=copies - on_loan,
                description=desc,
            )

        # ---- users --------------------------------------------------------
        users = {}
        for (uname, pwd, first, last, email, staff, superuser,
             phone, address) in USERS:
            user = User.objects.create_user(
                username=uname, password=pwd, email=email,
                first_name=first, last_name=last,
                is_staff=staff, is_superuser=superuser,
            )
            user.profile.phone = phone
            user.profile.address = address
            user.profile.save()
            users[uname] = user

        # ---- loans ---------------------------------------------------------
        def loan(member, title, issued_days_ago, returned_days_ago=None,
                 fine=0, fine_paid=True):
            """Create a historical/active loan with exact dates."""
            due = today - datetime.timedelta(days=issued_days_ago) \
                + datetime.timedelta(days=loan_days)
            returned = None
            if returned_days_ago is not None:
                returned = today - datetime.timedelta(days=returned_days_ago)
            record = BorrowRecord.objects.create(
                book=books[title], member=users[member],
                due_date=due, returned_on=returned,
                fine_amount=fine, fine_paid=fine_paid,
            )
            # auto_now_add stamps "now" — rewrite issued_on to the real date
            issued = timezone.now() - datetime.timedelta(days=issued_days_ago)
            BorrowRecord.objects.filter(pk=record.pk).update(issued_on=issued)
            return record

        # reader (Ayesha): one healthy loan, one overdue loan,
        # one unpaid fine, one clean return
        loan("reader", "Clean Code", issued_days_ago=9)                      # due in 5 days
        loan("reader", "1984", issued_days_ago=20)                           # 6 days overdue
        loan("reader", "Sapiens: A Brief History of Humankind",
             issued_days_ago=40, returned_days_ago=16, fine=100, fine_paid=False)
        loan("reader", "Atomic Habits",
             issued_days_ago=31, returned_days_ago=19)                       # on time

        # sadia: one healthy loan, one clean history
        loan("sadia", "The Hobbit", issued_days_ago=5)                       # due in 9 days
        loan("sadia", "Gitanjali", issued_days_ago=20, returned_days_ago=7)

        # tanvir: one nearly-due loan, one paid fine
        loan("tanvir", "Nondito Noroke", issued_days_ago=12)                 # due in 2 days
        loan("tanvir", "The Da Vinci Code",
             issued_days_ago=32, returned_days_ago=16, fine=20, fine_paid=True)

        self.stdout.write(self.style.SUCCESS(
            f"Demo data loaded: {len(BOOKS)} books, {len(CATEGORIES)} categories, "
            f"{len(USERS)} users, loans & fines seeded."
        ))
        self.stdout.write("Accounts → admin/admin123 (librarian) · "
                          "reader/reader123 (member) · sadia/sadia1234 · tanvir/tanvir1234")
