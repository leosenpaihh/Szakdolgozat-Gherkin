# Csoport: 61
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html

Feature: Test Existing Database and Spreadsheet Files

  Background:
    Given the application is launched

  Scenario: Use Spreadsheet to edit/save one or more text CSV
    When I connect to an existing database file and select "Text"
    And I browse and select the folder containing CSV file(s)
    And I check the option "Comma separated value files (*.csv)"
    And I save it as an odb file
    Then it can be saved successfully
    And the Tasks zone should show "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    And the Description should be empty
    And the Tables zone should list all CSV tables
    And the Preview zone should show a snapshot of each table
    And the Status bar should display "Database type: Text; Database name/database file path: C:\text(for example); User: none; IP: none"

  Scenario: Use Spreadsheet to connect to an existing spreadsheet
    When I connect to an existing database file and select "Spreadsheet"
    And I browse and select the folder containing Spreadsheet file(s)
    And I check the option "SpreadSheet' files"
    And I save it as an odb file
    Then it can be saved successfully
    And the Tasks zone should show "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    And the Description should be empty
    And the Tables zone should list all CSV tables
    And the Preview zone should show a snapshot of each table
    And the Status bar should display "Database type: Text; Database name/database file path: C:\text(for example); User: none; IP: none"

  Scenario: Verify alignment attributes between MS Excel and AOO Calc
    Given I open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx in MS Excel 2007
    When I open it in AOO
    Then it should be opened successfully
    And the alignment attributes should display the same between MS Excel and AOO Calc
