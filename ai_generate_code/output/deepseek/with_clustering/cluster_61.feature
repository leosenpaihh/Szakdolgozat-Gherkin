# Cluster: 61
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Database connection to existing text and spreadsheet files

  Scenario: AOOTest-1761_Existing_Text_DB_CSV_Table
    Given I launch AOO and click Database
    When I check option "Connect to an existing database file" and select "Text" in dropdown listbox, then click "Next"
    And I click "Browse" and select folder where csv file(s) are in and click OK
    Then one csv maps to one table, and if more csv files are in this folder, all csv tables are obtained
    When I check option "Comma separated value files (*.csv)" and click Finish
    And I save it as an odb file
    Then it can be saved successfully
    When I check Tasks zone
    Then task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    When I check Description
    Then nothing is in it
    When I check Tables zone
    Then all csv tables are listed
    When I check Preview zone and select Document
    Then a snapshot of table is listed for each table
    When I check Status bar
    Then database type is Text, database name/database file path is C:\text (for example), User is none, and IP is none

  Scenario: AOOTest-1762_Existing_SpreadSheet_Table
    Given I launch AOO and click Database
    When I check option "Connect to an existing database file" and select "Spreadsheet" in dropdown listbox, then click "Next"
    And I click "Browse" and select folder where Spreadsheet file(s) are in and click OK
    Then one spreadsheet maps to one table
    When I check option "SpreadSheet files" and click Finish
    And I save it as an odb file
    Then it can be saved successfully
    When I check Tasks zone
    Then task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    When I check Description
    Then nothing is in it
    When I check Tables zone
    Then all csv tables are listed
    When I check Preview zone and select Document
    Then a snapshot of table is listed for each table
    When I check Status bar
    Then database type is Text, database name/database file path is C:\text (for example), User is none, and IP is none

  Scenario: Cell style alignment display consistency between MS Excel 2007 and AOO Calc
    Given JRE is properly installed
    When I open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx from svn in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    When I check the alignment attributes in MS Excel 2007 and AOO Calc
    Then it displays the same between MS Excel and AOO Calc