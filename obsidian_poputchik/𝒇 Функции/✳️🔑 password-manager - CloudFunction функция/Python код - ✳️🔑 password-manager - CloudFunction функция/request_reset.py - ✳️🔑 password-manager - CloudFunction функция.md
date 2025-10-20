```python
import json
import os
import logging
import ydb
from custom_errors import NotFoundError
import password_manager_email  # <<< ИЗМЕНЕНИЕ: Импортируем локальный модуль

def handle_request_reset(session, email: str):
    """
    Находит пользователя по email, извлекает хеш его пароля и отправляет на почту.
    """
    tx = session.transaction(ydb.SerializableReadWrite())

    # 1. Ищем активного пользователя по email
    query_text = f"""
        PRAGMA TablePathPrefix('{os.environ['YDB_DATABASE']}');
        DECLARE $email AS Utf8;
        SELECT password_hash FROM users WHERE email = $email AND is_active = true;
    """
    result = tx.execute(session.prepare(query_text), {'$email': email})

    if not result[0].rows:
        tx.rollback()
        raise NotFoundError("User with this email not found or is not active.")

    current_password_hash = result[0].rows[0].password_hash
    tx.commit() # Завершаем транзакцию с БД перед отправкой email

    # 2. Отправляем email с хешем через локальный модуль
    email_sent = password_manager_email.send_password_reset_hash( # <<< ИЗМЕНЕНИЕ
        recipient_email=email,
        password_hash=current_password_hash
    )

    if not email_sent:
        logging.error(f"Failed to send password reset email to {email}.")
        # Это внутренняя ошибка сервера, а не ошибка клиента
        raise Exception("Failed to send email.")

    return {
        "statusCode": 200,
        "body": json.dumps({"message": "Password reset instructions have been sent to your email."})
    }
```