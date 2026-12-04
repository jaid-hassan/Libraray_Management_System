"""Custom MySQL backend that allows older MariaDB servers.

Django 6.x enforces a policy minimum of MariaDB 10.11, but XAMPP ships
MariaDB 10.4. This project only uses plain CRUD SQL that 10.4 fully
supports, so we skip Django's policy check while retaining the standard
backend behaviour in every other way.

To use it, set in settings.py::

    "ENGINE": "library_management.db_backends.mysql",

For production you should instead run MySQL 8+ or MariaDB 10.11+ with the
standard "django.db.backends.mysql" engine.
"""
from django.db.backends.mysql.base import DatabaseWrapper as BaseDatabaseWrapper


class DatabaseWrapper(BaseDatabaseWrapper):
    def check_database_version_supported(self):
        # Skip Django's minimum-version policy check (see module docstring).
        pass
