# Email-HTML-Table

[Читать на русском](README.ru.md)

The `PKG_EMAIL_TABLE` PL/SQL package builds an HTML table from cells stored in a global temporary table and returns it as a `CLOB`. Use the result in an email body or anywhere else you need an HTML table.


<p align="center">
  <img src="https://github.com/Ruslan-Shevyrev/MediaFilesToGitHub/blob/master/OracleEmailTable/media/OracleEmailTable.gif" width="350" title="OracleEmailTabel">
</p>

## Install

From the repository root, run the following in SQL*Plus or SQLcl.

```sql
@install.sql
```

## How to use

| Type | Name | Description |
| --- | --- | --- |
| Procedure | `INIT_TABLE` | Clears the temporary table for the current session and resets the position to row 1, column 1. Call it before building each new table. |
| Procedure | `ADD_VALUE(cVALUE CLOB)` | Stores the value in the current cell and advances to the next column in the same row. |
| Procedure | `NEXT_ROW` | Saves the current column position and moves to the first column of the next row. |
| Procedure | `PREV_ROW` | Moves up one row and restores the column position saved by the most recent `NEXT_ROW` call. Call only when the current row is greater than 1. |
| Function | `GET_TABLE` | Returns the generated HTML table as a `CLOB`. |

## Example

See [the example script](examples/EMAIL_TABLE_EXAMPLE.sql).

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

	-- DBMS_OUTPUT.PUT_LINE(cMAIL_TEXT); -- for test only
	-- Add your send to email here
	
END;
/
```

Generated HTML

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

Preview in an email

<p align="center">
  <img src="https://github.com/Ruslan-Shevyrev/MediaFilesToGitHub/blob/master/OracleEmailTable/media/OracleEmailTable1.png" width="1000" title="Table Example">
</p>

## Author

<a href="https://github.com/Ruslan-Shevyrev">
	<img src="https://github.com/Ruslan-Shevyrev/ruslan-shevyrev/blob/main/logo/ruslan-shevyrev-logo-signature-transparent.svg" width="260" alt="Ruslan Shevyrev on GitHub">
</a>