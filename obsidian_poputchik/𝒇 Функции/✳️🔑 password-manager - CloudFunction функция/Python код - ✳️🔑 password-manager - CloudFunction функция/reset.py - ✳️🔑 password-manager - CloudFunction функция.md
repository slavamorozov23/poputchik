```python
import json
import os
import ydb
from custom_errors import NotFoundError, AuthError
from utils import auth_utils

def handle_reset(session, email: str, new_password: str, current_password_hash: str):
    """
    Проверяет хеш текущего пароля, обновляет его и возвращает новый JWT токен.
    """
    tx = session.transaction(ydb.SerializableReadWrite())

    # 1. Ищем активного пользователя по email
    query_text = f"""
        PRAGMA TablePathPrefix('{os.environ['YDB_DATABASE']}');
        DECLARE $email AS Utf8;
        SELECT user_id, password_hash FROM users WHERE email = $email AND is_active = true;
    """
    result = tx.execute(session.prepare(query_text), {'$email': email})

    if not result[0].rows:
        tx.rollback()
        raise NotFoundError("User with this email not found or is not active.")

    user_data = result[0].rows[0]
    db_password_hash = user_data.password_hash
    user_id = user_data.user_id

    # 2. Сверяем хеш из запроса с хешем из БД
    if current_password_hash != db_password_hash:
        tx.rollback()
        raise AuthError("Invalid current password hash provided.")

    # 3. Хешируем новый пароль и обновляем в БД
    new_hashed_password = auth_utils.hash_password(new_password)

    update_query_text = f"""
        PRAGMA TablePathPrefix('{os.environ['YDB_DATABASE']}');
        DECLARE $user_id AS Utf8;
        DECLARE $new_hash AS Utf8;
        UPDATE users SET password_hash = $new_hash WHERE user_id = $user_id;
    """
    tx.execute(session.prepare(update_query_text), {
        '$user_id': user_id,
        '$new_hash': new_hashed_password
    })
    tx.commit()

    # 4. Генерируем новый токен для автоматического входа
    new_token = auth_utils.generate_jwt(user_id, email)

    return {
        "statusCode": 200,
        "body": json.dumps({"token": new_token})
    }
```