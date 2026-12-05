import openpyxl
from backend.db.connection import get_connection

book = openpyxl.open("files/Users_import.xlsx", read_only=True)

sheet = book.active

with get_connection() as conn:
    with conn.cursor() as cur:
        for row in sheet.iter_rows(min_row=2, values_only=True):
            role_name = row[4]

            if not role_name:
                continue

            cur.execute(
                """
                    Insert into roles (role_name)
                    values (%s)
                    on conflict (role_name) do nothing
                """, (role_name,)
            )

            cur.execute(
                "select role_id from roles where role_name = %s;", (role_name,)
            )

            role = cur.fetchone()
            role_id = role[0]

            print(f"Логин: {row[3]} | Роль: {role_name} | ID: {role_id}")

book.close()
print("Импорт ролей завершен")