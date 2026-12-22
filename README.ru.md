# Email-HTML-Table

[Read in English](README.md)

Пакет PL/SQL `PKG_EMAIL_TABLE` формирует HTML-таблицу из ячеек, сохранённых в глобальной временной таблице, и возвращает её как `CLOB`. Результат можно вставить в тело письма или использовать в другом месте, где нужна HTML-таблица.


<p align="center">
  <img src="https://github.com/Ruslan-Shevyrev/MediaFilesToGitHub/blob/master/OracleEmailTable/media/OracleEmailTable.gif" width="350" title="OracleEmailTabel">
</p>

## Установка

В SQL*Plus или SQLcl запустите команду из корневой папки репозитория.

```sql
@install.sql
```

## Как пользоваться

| Тип | Имя | Описание |
| --- | --- | --- |
| Процедура | `INIT_TABLE` | Очищает временную таблицу для текущей сессии и сбрасывает позицию на первую строку и первый столбец. Вызывайте перед созданием каждой новой таблицы. |
| Процедура | `ADD_VALUE(cVALUE CLOB)` | Записывает значение в текущую ячейку и переходит к следующему столбцу той же строки. |
| Процедура | `NEXT_ROW` | Запоминает текущую позицию столбца и переходит к первому столбцу следующей строки. |
| Процедура | `PREV_ROW` | Переходит на строку выше и восстанавливает позицию столбца, сохранённую при последнем вызове `NEXT_ROW`. Вызывайте, только если номер текущей строки больше 1. |
| Функция | `GET_TABLE` | Возвращает сформированную HTML-таблицу как `CLOB`. |

## Пример

См. [SQL-скрипт с примером](examples/EMAIL_TABLE_EXAMPLE.sql).

```
DECLARE 
	cMAIL_TEXT CLOB;
BEGIN
	PKG_EMAIL_TABLE.INIT_TABLE;
	PKG_EMAIL_TABLE.ADD_VALUE('Test First column 1');
	PKG_EMAIL_TABLE.ADD_VALUE('Test value 1');
	
	PKG_EMAIL_TABLE.NEXT_ROW;
	PKG_EMAIL_TABLE.ADD_VALUE('Test First column 2');
	PKG_EMAIL_TABLE.ADD_VALUE('Test value 2');
								
	cMAIL_TEXT:=PKG_EMAIL_TABLE.GET_TABLE;

	-- DBMS_OUTPUT.PUT_LINE(cMAIL_TEXT); -- только для проверки
	-- Добавьте здесь код отправки письма
	
END;
/
```

Сформированный HTML

```
<table style="width: 100%;margin: 0 auto 0 auto;"><tbody><tr><td><table style="width: 100%;"><tbody><tr><td style="background: #ebebeb;height: 40px;padding-left: 10px;padding-right: 10px;width: auto;white-space: nowrap;font-weight: bold;min-width: 160px;">Test First column 1</td><td style="background: #ebebeb;
                        			height: 40px;
                        			padding-left: 10px;
                        			padding-right: 10px;
                        			width: 100%;">Test value 1</td></tr><tr><td style="background: #ebebeb;height: 40px;padding-left: 10px;padding-right: 10px;width: auto;white-space: nowrap;font-weight: bold;min-width: 160px;">Test First column 2</td><td style="background: #ebebeb;
                        			height: 40px;
                        			padding-left: 10px;
                        			padding-right: 10px;
                        			width: 100%;">Test value 2</td></tr></tbody></table></td></tr></tbody></table>

```

Как таблица выглядит в письме

<p align="center">
  <img src="https://github.com/Ruslan-Shevyrev/MediaFilesToGitHub/blob/master/OracleEmailTable/media/OracleEmailTable1.png" width="1000" title="Table Example">
</p>

## Author

<a href="https://github.com/Ruslan-Shevyrev">
	<img src="https://github.com/Ruslan-Shevyrev/ruslan-shevyrev/blob/main/logo/ruslan-shevyrev-logo-signature-transparent.svg" width="260" alt="Ruslan Shevyrev on GitHub">
</a>
