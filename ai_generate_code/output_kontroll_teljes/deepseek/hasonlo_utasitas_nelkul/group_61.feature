# Csoport: 61
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html

Feature: Database connection to existing Text and Spreadsheet files

Scenario: AOOTest-1761 Existing Text DB CSV Table
Given Launch AOO and click Database
When In Database Wizard, check option "Connect to an existing database file" and select "Text" in dropdown listbox, then click "Next"
And Click "Browse" and select folder where csv file(s) in and click OK
Then One csv one table, if more csv in this folder, then will get all csv tables
When Check option " 'Comma separated value' files (*.csv) " and click Finish
And Save it as an odb file
Then It can be saved successfully
When Check Tasks zone
Then Task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
When Check Description
Then Nothing in it
When Check Tables zone
Then All csv tables are listed
When Check Preview zone
Then Select Document, a snapshot of table is listed for each table
When Check Status bar
Then Database type: Text; Database name/database file path: C:\text(for example); User: none; IP: none

Scenario: AOOTest-1762 Existing SpreadSheet Table
Given JRE properly installed
And Launch AOO and click Database
When In Database Wizard, check option "Connect to an existing database file" and select "Spreadsheet" in dropdown listbox, then click "Next"
And Click "Browse" and select folder where Spreadsheet file(s) in and click OK (one spreadsheet per one table)
And Check option "SpreadSheet' files" and click Finish
And Save it as an odb file
When Check Tasks zone
Then Task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
When Check Description
Then Nothing in it
When Check Tables zone
Then All csv tables are listed
When Check Preview zone
Then Select Document, a snapshot of table is listed for each table
When Check Status bar
Then Database type: Text; Database name/database file path: C:\text(for example); User: none; IP: none

Scenario: MS Excel 2007 Cell Style Alignment Display Comparison
Given Open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx from svn in MS Excel 2007
When Open it in AOO
Then It can be opened successfully
When Check the following alignment attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
Then It displays same between MS Excel and AOO Calc
