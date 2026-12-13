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

## Запуск PostgreSQL через Docker Compose

Вместо установки PostgreSQL на компьютер базу можно запустить в контейнере. Сервер API и веб-интерфейс
запускаются на компьютере, как описано выше; в контейнерах работают только PostgreSQL (сервис `db`)
и вспомогательная проверка подключения (сервис `db-check`).

Предварительные требования: Docker Desktop (Docker Engine с Linux-контейнерами) и Docker Compose
(команда `docker compose`).

1. Создать файл `.env` по образцу и указать в нём собственный локальный пароль:
   `cp .env.example .env`, затем заменить значение `POSTGRES_PASSWORD`. Файл `.env` в Git не добавляется.
2. Собрать образ проверки и запустить сервисы: `docker compose up --build -d`.
3. Проверить состояние: `docker compose ps -a` — сервис `db` в состоянии `Up (healthy)`, сервис `db-check`
   завершён с кодом 0 (`Exited (0)`): это одноразовая проверка.
4. Импортировать скрипт базы данных (один раз, в пустую базу):
   `docker compose cp database/shoe_store.sql db:/tmp/shoe_store.sql`,
   `docker compose exec db psql -v ON_ERROR_STOP=1 -U shoe_user -d shoe_store -f /tmp/shoe_store.sql`.
5. Повторить проверку: `docker compose run --rm db-check` — ожидается `OK: база=shoe_store; таблиц=5`.
6. Указать в `config.ini` адрес контейнерной базы: `host = localhost`, `port = 5433` (значение
   `POSTGRES_HOST_PORT`), пароль — как в `.env`. Внутри Compose сервис `db-check` обращается к базе
   по имени сервиса `db` и порту 5432.
7. Запустить сервер API и открыть веб-интерфейс (см. раздел «Установка и запуск»).
8. Остановить сервисы: `docker compose stop`, возобновить: `docker compose start`.
   Журналы: `docker compose logs --tail=40 db` и `docker compose logs --tail=40 db-check`.

Не выполняйте `docker compose down -v`: эта команда удаляет контейнеры вместе с томами.

## Постоянное хранение и сети

**Том.** Файлы PostgreSQL хранятся в именованном томе `db_data` (в Docker он называется
`shoe-shop_db_data`), подключённом к каталогу `/var/lib/postgresql/data` контейнера `db`. Том не зависит
от жизненного цикла контейнера: данные сохраняются при `docker compose stop`, `docker compose down`
и `docker compose up -d --force-recreate db`. Проверить том: `docker volume ls --filter name=shoe-shop`,
`docker volume inspect shoe-shop_db_data`.

**Резервная копия.** Копии хранятся в каталоге `backups/`, который исключён из Git.

```
mkdir backups
docker compose exec db pg_dump -U shoe_user -d shoe_store -f /tmp/shoe_store_backup.sql
docker compose cp db:/tmp/shoe_store_backup.sql ./backups/shoe_store_backup.sql
```

**Восстановление** (только в пустую базу, например в новый том):

```
docker compose cp ./backups/shoe_store_backup.sql db:/tmp/restore.sql
docker compose exec db psql -v ON_ERROR_STOP=1 -U shoe_user -d shoe_store -f /tmp/restore.sql
```

Ошибка `relation already exists` означает, что база не пуста: не удаляйте таблицы, а выясните, какие
данные уже есть в томе.

**Запуск:** `docker compose up -d`, проверка: `docker compose ps -a` и `docker compose run --rm db-check`.

**Сеть и адреса.** Сервисы `db` и `db-check` подключены к пользовательской сети `shoe-backend`
(драйвер bridge, в Docker — `shoe-shop_shoe-backend`):

- `db-check` и другие контейнеры сети обращаются к базе по имени сервиса: `db:5432`;
- сервер API на компьютере подключается к опубликованному порту `localhost:5433` (`config.ini`);
- порт опубликован только на интерфейсе `127.0.0.1` (`docker compose port db 5432`), из локальной сети
  база недоступна; для `db-check` публикация порта не нужна.

**Внимание.** `docker compose stop` только останавливает контейнеры; `docker compose down` удаляет
контейнеры и сети проекта, но сохраняет именованные тома; `docker compose down -v` удаляет и тома —
вместе с ними будет потеряна база. Не выполняйте `down -v` без свежей резервной копии.

## Структура репозитория

- `source/src/` — сервер API (FastAPI): маршруты, схемы, модели базы данных
- `source/frontend/` — веб-интерфейс (HTML, CSS, JavaScript)
- `source/requirements/` — список зависимостей
- `static/images/` — изображения товаров, логотип, иконка, `picture.png`
- `static/xls/` — исходные данные для импорта из Excel
- `database/` — скрипт базы данных
- `docs/` — ER-диаграмма
- `docker/db-check/` — образ проверки подключения к PostgreSQL (Dockerfile, `check_db.py`)
- `compose.yaml`, `.env.example` — запуск PostgreSQL и проверки через Docker Compose
- `xls_parse.py` — импорт пользователей, пунктов выдачи и заказов из Excel

## База данных

ER-диаграмма базы данных находится в файле `docs/er_diagram.pdf` (исходный текст для Graphviz —
`docs/er_diagram.dot`). Основные таблицы:

- `users` — пользователи: роль, ФИО, логин, хеш пароля;
- `products` — товары: артикул (первичный ключ), наименование, цена, поставщик, производитель,
  категория, скидка, количество на складе, описание, имя файла изображения;
- `pickup_points` — адреса пунктов выдачи;
- `orders` — заказы: номер, даты заказа и доставки, пункт выдачи, ФИО клиента, код получения, статус;
- `order_product` — состав заказа: заказ, товар, количество.

Связи: пункт выдачи — заказы (1 : N), заказ — состав заказа (1 : N), товар — состав заказа (1 : N);
через таблицу `order_product` заказы и товары связаны отношением «многие ко многим».

## Автор

Власов Егор, группа ЩПКО-01-23
