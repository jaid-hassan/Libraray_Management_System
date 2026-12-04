# Make PyMySQL work as a drop-in replacement for mysqlclient if only
# PyMySQL is installed (mysqlclient is preferred and used by default).
try:
    import pymysql

    pymysql.install_as_MySQLdb()
except ImportError:
    pass
