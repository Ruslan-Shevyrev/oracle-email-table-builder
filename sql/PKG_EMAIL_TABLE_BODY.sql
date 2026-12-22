CREATE OR REPLACE PACKAGE BODY PKG_EMAIL_TABLE
AS

nROW_LAST 		NUMBER := 1;
nCOLUMN_PREV	NUMBER := 1;
nCOLUMN_LAST 	NUMBER := 1;

-- init table
PROCEDURE INIT_TABLE
AS
BEGIN
	DELETE FROM EMAIL_TABLE;
	nROW_LAST 		:= 1;
	nCOLUMN_LAST	:= 1;
	nCOLUMN_PREV	:= 1;
END INIT_TABLE;

-- add value
PROCEDURE ADD_VALUE(cVALUE CLOB)
AS
BEGIN 
	INSERT INTO EMAIL_TABLE
				(ROW_NUMB,
				COLUMN_NUMB,
				VALUE)
		VALUES(nROW_LAST,
				nCOLUMN_LAST,
				cVALUE);
	nCOLUMN_LAST := nCOLUMN_LAST+1;
END ADD_VALUE;

-- to the next row
PROCEDURE NEXT_ROW
AS
BEGIN 
	nROW_LAST		:= nROW_LAST+1;
	nCOLUMN_PREV	:= nCOLUMN_LAST;
	nCOLUMN_LAST	:= 1;
END NEXT_ROW;

-- to theprevious row
PROCEDURE PREV_ROW
AS
BEGIN 
	nROW_LAST		:=nROW_LAST-1;
	nCOLUMN_LAST	:=nCOLUMN_PREV;
END PREV_ROW;

-- get clob table
FUNCTION GET_TABLE RETURN CLOB
AS 
	cTABLE		CLOB;
BEGIN 
	
	cTABLE:='<table style="width: 100%;margin: 0 auto 0 auto;">'||
    				'<tbody>'||
        				'<tr>'||
            				'<td>'||
            			     	'<table style="width: 100%;">'||
                    				'<tbody>';
                
	FOR nROW IN 1..nROW_LAST
	LOOP
		cTABLE := cTABLE||'<tr>';
		FOR c_row IN (SELECT COLUMN_NUMB,
							 VALUE
						FROM EMAIL_TABLE
						WHERE ROW_NUMB = nROW
						ORDER BY COLUMN_NUMB)
		LOOP
			IF c_row.COLUMN_NUMB = 1 THEN 
				cTABLE := cTABLE||'<td style="background: #ebebeb;'||
									'height: 40px;'||
									'padding-left: 10px;'||
									'padding-right: 10px;'||
									'width: auto;'||
									'white-space: nowrap;'||
									'font-weight: bold;'||
									'min-width: 160px;">'||
										c_row.VALUE||
									 '</td>';
			ELSE
				cTABLE := cTABLE||'<td style="background: #ebebeb;
                        			height: 40px;
                        			padding-left: 10px;
                        			padding-right: 10px;
                        			width: 100%;">'||
										c_row.VALUE||
									 '</td>';
			END IF;
		END LOOP;
		cTABLE := cTABLE||'</tr>';
	END LOOP;
	cTABLE := cTABLE||'</tbody>'||
               		'</table>'||
				'</td>'||
        	'</tr>'||
    	'</tbody>'||
	'</table>';

	RETURN cTABLE;
END GET_TABLE;

END PKG_EMAIL_TABLE;
/
