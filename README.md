# ShoeShop — каталог и заказы магазина обуви

Учебный проект демонстрационного экзамена: информационная система магазина обуви ООО «Обувь»
с веб-интерфейсом, сервером API и базой данных PostgreSQL.

## Возможности

- просмотр каталога обуви с ценой, скидкой и наличием (гость, клиент);
- поиск по нескольким словам, фильтр по поставщику и сортировка по количеству (менеджер, администратор);
- добавление, изменение и удаление товаров, загрузка изображений (администратор);
- просмотр заказов (менеджер, администратор), создание и изменение заказов (администратор).

## Требования

- Python 3.10 или новее
- PostgreSQL 14
- библиотеки из файла `source/requirements/requirements.txt`

## Установка и запуск

1. Клонировать репозиторий: `git clone https://github.com/Macaroniu/shoe-shop.git`
2. Создать окружение и установить зависимости:
   `python3 -m venv .venv`, `source .venv/bin/activate` (в Windows: `.venv\Scripts\activate`),
   `pip install -r source/requirements/requirements.txt`
3. Создать базу данных `shoe_store` и пользователя `shoe_user`, загрузить скрипт:
   `psql -U shoe_user -d shoe_store -f database/shoe_store.sql`
4. Скопировать `config.ini.example` в `config.ini` и указать параметры подключения.
   Файл `config.ini` в Git не добавляется.
5. Запустить сервер из корня проекта: `PYTHONPATH=source uvicorn src.entrypoints.main:app --port 8000`
   (в Windows PowerShell: `$env:PYTHONPATH="source"; uvicorn src.entrypoints.main:app --port 8000`).
6. Открыть в браузере файл `source/frontend/index.html`.

Учебные учётные записи администратора, менеджера и клиента создаёт модуль `source/src/db/init_db.py`
(они уже есть в скрипте `database/shoe_store.sql`).

## Структура репозитория

- `source/src/` — сервер API (FastAPI): маршруты, схемы, модели базы данных
- `source/frontend/` — веб-интерфейс (HTML, CSS, JavaScript)
- `source/requirements/` — список зависимостей
- `static/images/` — изображения товаров, логотип, иконка, `picture.png`
- `static/xls/` — исходные данные для импорта из Excel
- `database/` — скрипт базы данных
- `docs/` — ER-диаграмма
- `xls_parse.py` — импорт пользователей, пунктов выдачи и заказов из Excel

## Автор

Власов Егор, группа ЩПКО-01-23
