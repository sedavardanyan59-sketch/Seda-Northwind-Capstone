import os
from dotenv import load_dotenv

load_dotenv()

def get_db_config():
    return {
        "server": os.getenv("DB_SERVER", "localhost"),
        "database": os.getenv("DB_NAME", "SedaNorthwindDW"),
        "driver": os.getenv("DB_DRIVER", "ODBC Driver 18 for SQL Server"),
        "trusted": os.getenv("DB_TRUSTED_CONNECTION", "yes").lower() == "yes",
        "username": os.getenv("DB_USERNAME", ""),
        "password": os.getenv("DB_PASSWORD", ""),
        "encrypt": os.getenv("DB_ENCRYPT", "no"),
        "trust_cert": os.getenv("DB_TRUST_SERVER_CERTIFICATE", "yes"),
    }
