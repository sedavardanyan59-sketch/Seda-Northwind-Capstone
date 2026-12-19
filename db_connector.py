from sqlalchemy import create_engine
from urllib.parse import quote_plus
from .config import get_db_config

def get_engine(database=None):
    c = get_db_config()
    db = database or c["database"]
    parts = [
        f"DRIVER={{{c['driver']}}}",
        f"SERVER={c['server']}",
        f"DATABASE={db}",
        f"Encrypt={c['encrypt']}",
        f"TrustServerCertificate={c['trust_cert']}",
    ]
    if c["trusted"]:
        parts.append("Trusted_Connection=yes")
    else:
        parts.extend([f"UID={c['username']}", f"PWD={c['password']}"])
    connection_string = ";".join(parts) + ";"
    return create_engine("mssql+pyodbc:///?odbc_connect=" + quote_plus(connection_string),
                         fast_executemany=True, pool_pre_ping=True)
