
Идентификатор - d4egbiv6k8q5r2cjen9d
Описание - 🔑 Управляет сбросом пароля пользователя через подтверждение по email.
Точка входа - index.handler
Таймаут - 15 сек

---
### Конвейер работы

На входе:
    -> Тело запроса:
        - `action` (string, **обязательно**): `REQUEST_RESET`, `RESET`.
        - `email` (string, **обязательно**): Email пользователя.
        - `new_password` (string, **обязательно для `RESET`**): Новый пароль.
        - `current_password_hash` (string, **обязательно для `RESET`**): Хеш текущего пароля из email.

Внутренняя работа:
    -> **Парсинг и валидация**: Извлекаются `action` и `email`.
    -> **Подключение к БД**: Инициализируется драйвер YDB для `jwt-database`.
    -> **Маршрутизация по `action`**:
        -> **`REQUEST_RESET`**:
            -> В `jwt-database` ищется активный пользователь по `email`.
            -> Если не найден, ошибка 404.
            -> Извлекается `password_hash`.
            -> С помощью `password_manager_email` отправляется письмо с хешем.
            -> Возвращается 200 OK.
        -> **`RESET`**:
            -> Проверяется наличие `new_password` и `current_password_hash`.
            -> В `jwt-database` ищется активный пользователь по `email`.
            -> Если не найден, ошибка 404.
            -> Сравнивается `current_password_hash` из запроса с `password_hash` из БД. Если не совпадают, ошибка 401.
            -> `new_password` хешируется с помощью `utils.auth_utils.hash_password`.
            -> В `jwt-database` обновляется поле `password_hash`.
            -> **После успешного обновления генерируется новый JWT токен для пользователя с помощью `utils.auth_utils.generate_jwt`.**
            -> Возвращается 200 OK с новым токеном.
    -> **Обработка исключений**: Логируются ошибки, возвращаются соответствующие статусы.

На выходе:
    -> `200 OK` (для `REQUEST_RESET`): `{"message": "Password reset instructions have been sent to your email."}`
    -> `200 OK` (для `RESET`): **`{"token": "<jwt_token>"}`**
    -> `400 Bad Request`: Неверные или отсутствующие параметры.
    -> `401 Unauthorized`: Предоставлен неверный хеш текущего пароля.
    -> `404 Not Found`: Пользователь с указанным email не найден.
    -> `500 Internal Server Error`: Внутренняя ошибка сервера.

---
#### Зависимости и окружение
- **Необходимые утилиты**:
    - `utils/auth_utils.py` [[📄 utils - auth_utils.md]]
    - `utils/ydb_utils.py` [[📄 utils - ydb_utils.md]]
    - `utils/request_parser.py` [[📄 utils - request_parser.md]]
    - `password_manager_email.py` (локальный для функции)
- **Переменные окружения**:
	- `YDB_ENDPOINT`, `YDB_DATABASE` ([[💾 jwt-database - База данных YandexDatabase.md]])
	- `SA_KEY_FILE` ([[ydb_sa_key.json.md]])
	- `JWT_SECRET`
    - `UNISENDER_API_KEY`, `UNISENDER_SENDER_EMAIL`, `UNISENDER_SENDER_NAME`, `UNISENDER_LIST_ID` (для отправки email)