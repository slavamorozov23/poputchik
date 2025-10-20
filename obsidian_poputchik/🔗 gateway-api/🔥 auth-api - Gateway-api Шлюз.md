
Идентификатор - d5dq1774ef3d58c82i0p
Имя - auth-api
Служебный домен - https://d5dq1774ef3d58c82i0p.laqt4bj7.apigw.yandexcloud.net

---
### Спецификация

```yaml
openapi: 3.0.0
info:
  title: Authentication API
  version: 1.2.0 # Версия обновлена, т.к. добавлены методы сброса пароля

x-yc-apigateway:
  cors:
    origin: "*" 
    methods:
      - "POST"
      - "OPTIONS"
    allowedHeaders:
      - "Content-Type"
      - "Authorization"
    allowCredentials: true
    maxAge: 3600

servers:
- url: https://d5dq1774ef3d58c82i0p.laqt4bj7.apigw.yandexcloud.net

paths:
  /register-request:
    post:
      summary: Запросить код для регистрации нового пользователя
      operationId: registerRequest
      tags: [Authentication]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              properties:
                email: { type: string }
                password: { type: string }
                user_name: { type: string }
              required: [email, password, user_name]
      x-yc-apigateway-integration:
        type: cloud_functions
        function_id: d4e017m7psb5bh13cguc
        service_account_id: ajeqgf1b9i412b1cqngu

  /register-confirm:
    post:
      summary: Подтвердить регистрацию с помощью кода
      operationId: registerConfirm
      tags: [Authentication]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              properties:
                email: { type: string }
                code: { type: string }
              required: [email, code]
      x-yc-apigateway-integration:
        type: cloud_functions
        function_id: d4eh6u1mh2ho69eo9feo
        service_account_id: ajeqgf1b9i412b1cqngu

  /accept-invitation:
    post:
      summary: Активировать приглашение сотрудника с помощью ключа
      operationId: acceptInvitation
      tags: [Authentication]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              properties:
                invitation_key: { type: string }
              required: [invitation_key]
      x-yc-apigateway-integration:
        type: cloud_functions
        function_id: d4ek5l50tl7lsh5kartj
        service_account_id: ajeqgf1b9i412b1cqngu 
      responses:
        '200':
          description: Приглашение успешно принято.
        '400':
          description: Неверные параметры запроса.
        '404':
          description: Ключ приглашения не найден или уже использован.

  /login:
    post:
      summary: Войти в систему и получить/вернуть существующий токен
      operationId: login
      tags: [Authentication]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              properties:
                email: { type: string }
                password: { type: string }
              required: [email, password]
      x-yc-apigateway-integration:
        type: cloud_functions
        function_id: d4eieie6pucjultguj74
        service_account_id: ajeqgf1b9i412b1cqngu

  /refresh-token:
    post:
      summary: Принудительно пересоздать и получить новый токен
      operationId: refreshToken
      tags: [Authentication]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              properties:
                email: { type: string }
                password: { type: string }
              required: [email, password]
      x-yc-apigateway-integration:
        type: cloud_functions
        function_id: d4eqs75u3l09fqque4sn
        service_account_id: ajeqgf1b9i412b1cqngu

  /password/request-reset:
    post:
      summary: Запросить сброс пароля по email
      operationId: requestPasswordReset
      tags: [Password Management]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              properties:
                email: { type: string }
              required: [email]
      x-yc-apigateway-integration:
        type: cloud_functions
        function_id: d4egbiv6k8q5r2cjen9d # ID функции password-manager
        service_account_id: ajeqgf1b9i412b1cqngu
        context:
          action: REQUEST_RESET # Передаем тип операции в функцию
      responses:
        '200':
          description: Инструкции по сбросу пароля отправлены.
        '404':
          description: Пользователь не найден.

  /password/reset:
    post:
      summary: Подтвердить сброс и установить новый пароль
      operationId: resetPassword
      tags: [Password Management]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              properties:
                email: { type: string }
                new_password: { type: string }
                current_password_hash: { type: string }
              required: [email, new_password, current_password_hash]
      x-yc-apigateway-integration:
        type: cloud_functions
        function_id: d4egbiv6k8q5r2cjen9d # ID функции password-manager
        service_account_id: ajeqgf1b9i412b1cqngu
        context:
          action: RESET # Передаем тип операции в функцию
      responses:
        '200':
          description: Пароль успешно сброшен, возвращен новый JWT токен.
        '400':
          description: Неверные параметры запроса.
        '401':
          description: Неверный хеш текущего пароля.
```