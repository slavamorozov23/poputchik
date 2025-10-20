```python
class LogicError(Exception):
    """Ошибка в логике запроса (неверные или отсутствующие параметры)."""
    pass

class NotFoundError(Exception):
    """Запрошенный ресурс (пользователь) не найден."""
    pass

class AuthError(Exception):
    """Ошибка аутентификации (неверный хеш пароля)."""
    pass
```