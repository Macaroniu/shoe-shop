import configparser
import os
from pathlib import Path

from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL
from sqlalchemy.exc import OperationalError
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


def check_connection():
    """Проверка подключения к базе данных при запуске сервера."""
    try:
        with engine.connect() as connection:
            connection.execute(text("SELECT 1"))
    except OperationalError as exc:
        url = engine.url
        if os.getenv("DATABASE_URL"):
            source = "переменную окружения DATABASE_URL"
        else:
            source = f"раздел [database] файла {CONFIG_PATH}"
        raise RuntimeError(
            f"Не удалось подключиться к базе данных {url.database} на сервере {url.host}:{url.port} "
            f"(пользователь {url.username}). Проверьте {source} и убедитесь, что сервер PostgreSQL запущен."
        ) from exc


def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()
