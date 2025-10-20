```python
import json
import logging
import ydb
from utils import ydb_utils, request_parser

# Импорт локальных модулей
from request_reset import handle_request_reset
from reset import handle_reset
from custom_errors import LogicError, NotFoundError, AuthError

logging.getLogger().setLevel(logging.INFO)

def handler(event, context):
    try:
        # Сначала получаем action из контекста, как это делает API Gateway
        action = (
            event.get('requestContext', {})
                 .get('apiGateway', {})
                 .get('operationContext', {})
                 .get('action')
        )

        data = request_parser.parse_request_body(event)
        email = data.get('email', '').lower()

        if not all([action, email]):
            raise LogicError("`action` and `email` are required parameters.")

        driver = ydb_utils.get_ydb_driver() # Используем основную jwt-database
        pool = ydb.SessionPool(driver)

        def transaction_router(session):
            if action == 'REQUEST_RESET':
                return handle_request_reset(session, email)

            elif action == 'RESET':
                new_password = data.get('new_password')
                current_password_hash = data.get('current_password_hash')
                if not all([new_password, current_password_hash]):
                    raise LogicError("`new_password` and `current_password_hash` are required for RESET action.")
                return handle_reset(session, email, new_password, current_password_hash)

            else:
                raise LogicError(f"Invalid action specified: '{action}'. Valid actions are 'REQUEST_RESET', 'RESET'.")

        return pool.retry_operation_sync(transaction_router)

    except LogicError as e:
        return {"statusCode": 400, "body": json.dumps({"message": str(e)})}
    except AuthError as e:
        return {"statusCode": 401, "body": json.dumps({"message": str(e)})}
    except NotFoundError as e:
        return {"statusCode": 404, "body": json.dumps({"message": str(e)})}
    except Exception as e:
        logging.error(f"Error processing password request for {data.get('email', 'N/A')}: {e}", exc_info=True)
        return {"statusCode": 500, "body": json.dumps({"message": "Internal Server Error"})}
```