# Cluster: 61
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-1761_Existing_Text_DB_CSV_Table.html
Feature: Edit and save text CSV tables using Spreadsheet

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

# Source: AOOTest-1762_Existing_SpreadSheet_Table.html
Feature: AOOTest-1762 Existing SpreadSheet Table

Scenario: Connect to an existing spreadsheet database file
Given AOO is launched
When I click Database
And in Database Wizard, I check option "Connect to an existing database file"
And I select "Spreadsheet" in dropdown listbox
And I click "Next"
And I click "Browse" and select folder where Spreadsheet file(s) are located
And I click OK
And I check option "SpreadSheet files"
And I click Finish
And I save it as an odb file
Then Tasks zone shows task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
And Description zone is empty
And Tables zone lists all spreadsheet tables
And Preview zone lists a snapshot of table for each table when Document is selected
And Status bar shows Database type: Text, Database name/database file path, User: none, IP: none

Scenario: Open MS2007FFCSC_CellStyle_Alignment.xlsx in MS Excel 2007 and AOO
Given JRE is properly installed
And the sample document MS2007FFCSC_CellStyle_Alignment.xlsx is opened in MS Excel 2007
When I open the same document in AOO
Then it can be opened successfully
And the alignment attributes display the same between MS Excel and AOO Calc

