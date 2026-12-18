# Csoport: 61
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html

Feature: Database connection to existing text and spreadsheet files

  Scenario: Connect to existing Text CSV database file
    Given AOO is launched
    When I click Database
    And In Database Wizard, I check option "Connect to an existing database file" and select "Text" in dropdown listbox
    And I click "Next"
    And I click "Browse" and select folder where csv file(s) are located and click OK
    Then One csv produces one table, and if more csv files are in this folder, all csv tables are shown
    When I check option "Comma separated value files (*.csv)" and click Finish
    And I save it as an odb file
    Then It can be saved successfully
    And In Tasks zone, task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    And Description zone contains nothing
    And Tables zone lists all csv tables
    And In Preview zone, selecting Document shows a snapshot of table for each table
    And Status bar shows Database type: Text; Database name/database file path: C:\text (for example); User: none; IP: none

  Scenario: Connect to existing Spreadsheet database file
    Given AOO is launched
    When I click Database
    And In Database Wizard, I check option "Connect to an existing database file" and select "Spreadsheet" in dropdown listbox
    And I click "Next"
    And I click "Browse" and select folder where Spreadsheet file(s) are located and click OK
    Then One spreadsheet produces one table
    When I check option "SpreadSheet files" and click Finish
    And I save it as an odb file
    Then It can be saved successfully
    And In Tasks zone, task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    And Description zone contains nothing
    And Tables zone lists all csv tables
    And In Preview zone, selecting Document shows a snapshot of table for each table
    And Status bar shows Database type: Text; Database name/database file path: C:\text (for example); User: none; IP: none

  Scenario: Verify alignment display of MS Excel 2007 spreadsheet in AOO Calc
    Given JRE is properly installed
    When I open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx from svn in MS Excel 2007
    And I open it in AOO
    Then It can be opened successfully
    And The alignment attributes display the same between MS Excel and AOO Calc
