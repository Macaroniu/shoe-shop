import configparser
import os
from pathlib import Path

from sqlalchemy import create_engine
from sqlalchemy.engine import URL
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker

# Параметры подключения хранятся в файле config.ini в корне проекта (в Git не входит).
# Другой путь можно указать в переменной окружения SHOE_SHOP_CONFIG.
CONFIG_PATH = Path(os.getenv("SHOE_SHOP_CONFIG", Path(__file__).resolve().parents[3] / "config.ini"))


def get_database_url():
    """Строка подключения: переменная DATABASE_URL (если задана) или раздел [database] файла config.ini."""
    if os.getenv("DATABASE_URL"):
        return os.environ["DATABASE_URL"]
    config = configparser.ConfigParser()
    config.read(CONFIG_PATH, encoding="utf-8")
    if "database" not in config:
        raise RuntimeError(
            f"Не найден раздел [database] в файле {CONFIG_PATH}. "
            "Скопируйте config.ini.example в config.ini и укажите параметры подключения."
        )
    db = config["database"]
    return URL.create(
        "postgresql+psycopg2",
        username=db["user"],
        password=db["password"],
        host=db["host"],
        port=int(db["port"]),
        database=db["name"],
    )


DATABASE_URL = get_database_url()

engine = create_engine(DATABASE_URL)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

Base = declarative_base()


def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()
