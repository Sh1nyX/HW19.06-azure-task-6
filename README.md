# Звіт: Міграція бази даних за допомогою BACPAC

## 1. Назва локальної та віддаленої бази даних

- Локальна база даних: `MigrationTestDB`.
- Віддалена база даних: `MigrationTask6`.
- СУБД: Microsoft SQL Server (локально та AWS RDS SQL Server).

## 2. Обраний метод імпорту

Для міграції використано `MigrationTestDB.bacpac`. Імпорт до AWS RDS SQL Server виконано за допомогою утиліти SqlPackage.

## 3. Результати перевірки

Після імпорту перевірено таблицю `Products`.

У таблиці збережено всі три записи:

| Id | Name | Price |
|---:|---|---:|
| 1 | Laptop | 999.99 |
| 2 | Mouse | 25.50 |
| 3 | Keyboard | 75.00 |

Структура таблиці та дані успішно перенесені.

## 4. Чи були помилки

Під час імпорту виникло попередження про можливу несумісність цільової платформи SQL Server 2022 із SQL Server 2019. Попри це, імпорт завершився успішно.

<img width="1101" height="572" alt="изображение" src="https://github.com/user-attachments/assets/aa4b3a7e-2a2e-4806-b006-dcc9865bffe7" />

<img width="1034" height="910" alt="изображение" src="https://github.com/user-attachments/assets/e0afb920-0996-4cbb-9db0-9cc59d985869" />

