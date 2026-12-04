# 📚 OpenShelf — Library Management System

A complete, full-stack library management system built with **Python**, **Django**
and **MySQL**. Members can browse the catalogue, borrow books and track their
loans and fines; librarians manage books, categories, members, loans and
payments from a dedicated admin panel.

---

## ✨ Features

### Members
- Browse, search and filter the book catalogue (by title, author, ISBN, category, availability)
- Book detail pages with availability and related books
- One-click **borrowing** (max 3 active loans, 14-day loan period)
- **Return books** from the dashboard — fines (৳10/day late) are calculated automatically
- Personal dashboard: active loans, due-date countdowns, overdue alerts, loan history and unpaid fines
- Automatic membership ID on registration

### Librarians (staff)
- Overview dashboard: catalogue size, books on loan, overdue count, unpaid fines, recent activity and a mini popularity chart
- Full **book management**: add, edit, delete, search (with optional cover image upload)
- **Category management** with book counts
- **Member directory** with loans and fines per member
- **Active loans** list with one-click return processing and an "overdue only" filter
- Complete **loan history** with fine tracking and "mark as paid"
- Stock is always kept consistent (available copies = total − active loans)

### Technical
- MySQL/MariaDB database with proper indexing and transactions (`select_for_update` on borrowing to prevent race conditions)
- Django ORM aggregations, pagination, context processors, custom template filters
- Generated gradient book covers (deterministic per title) with optional uploaded covers
- Flash/toast notifications, CSRF protection, staff-only route guards

---

## 🚀 Quick start

```bash
# 1. Install dependencies
pip install -r requirements.txt

# 2. Create the MySQL database and user (one-time)
#    Linux/macOS:
mysql -u root -p < db_setup.sql
#    or manually:
mysql -u root -p -e "CREATE DATABASE library_db CHARACTER SET utf8mb4; \
  CREATE USER 'library_user'@'localhost' IDENTIFIED BY 'library_pass'; \
  GRANT ALL ON library_db.* TO 'library_user'@'localhost'; FLUSH PRIVILEGES;"

#    Windows (XAMPP): C:\xampp\mysql\bin\mysql.exe -u root < db_setup.sql
#    Windows (MySQL Server): "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p < db_setup.sql
#    phpMyAdmin users: paste db_setup.sql into the SQL tab and press Go.

# 3. Apply migrations and load demo data
python manage.py migrate
python manage.py seed_demo

# ...or instead of migrate + seed, restore the ready-made database:
# mysql -u root -p < library_db_dump.sql

# 4. Run the development server
python manage.py runserver
```

### Common errors

| Error | Cause | Fix |
|---|---|---|
| `Access denied for user 'library_user'@'...'` | the MySQL user doesn't exist or the password differs | run `db_setup.sql`, or change `USER`/`PASSWORD` in `library_management/settings.py` to your own MySQL login (e.g. XAMPP: `root` with empty password) |
| `Can't connect to MySQL server` | MySQL service isn't running | start it (XAMPP Control Panel → Start MySQL, or Windows Services → MySQL) |
| `#1034 Index for table 'global_priv' is corrupt` | your XAMPP/MariaDB system table is damaged (unclean shutdown) | quick workaround: skip user creation — set `USER: "root"`, `PASSWORD: ""` in settings.py and import `library_db_dump.sql`; proper fix: `REPAIR TABLE mysql.global_priv USE_FRM;` or `aria_chk --recover` with the server stopped |

Then open http://127.0.0.1:8000

## 👥 Demo accounts

| Role      | Username | Password    |
|-----------|----------|-------------|
| Librarian | `admin`  | `admin123`  |
| Member    | `reader` | `reader123` |
| Member    | `sadia`  | `sadia1234` |
| Member    | `tanvir` | `tanvir1234`|

The demo member `reader` has one healthy loan, one **overdue** loan and one
**unpaid fine**, so every state of the system is visible immediately.
Reload demo data any time with `python manage.py seed_demo --flush`.

## ⚙️ Configuration

Database credentials can be overridden with environment variables:
`DB_NAME`, `DB_USER`, `DB_PASSWORD`, `DB_HOST`, `DB_PORT`.

Library business rules live at the bottom of
`library_management/settings.py`:

```python
LOAN_PERIOD_DAYS = 14   # days per loan
MAX_ACTIVE_LOANS = 3    # max simultaneous loans per member
FINE_PER_DAY = 10       # ৳ per overdue day
```

## 📁 Project structure

```
library-management-system/
├── library_management/       # Django project (settings, root URLs, WSGI)
├── library/                  # main application
│   ├── models.py             # Book, Category, MemberProfile, BorrowRecord
│   ├── views.py              # public pages, member actions, staff panel
│   ├── forms.py              # registration, book & category forms
│   ├── signals.py            # auto-create member profiles
│   ├── context_processors.py # business rules exposed to templates
│   ├── templatetags/         # cover gradients, ৳ formatting…
│   └── management/commands/seed_demo.py
├── templates/                # base layout + all pages
├── static/css/style.css      # hand-crafted design system
├── media/                    # uploaded book covers
├── manage.py
└── requirements.txt
```
