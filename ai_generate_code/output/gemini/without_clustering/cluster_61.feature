# Cluster: 61
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-1761_Existing_Text_DB_CSV_Table.html
Feature: Existing Text Database CSV Table

  Scenario: Verify existing text CSV tables in Database
    Given I launch AOO and click Database
    When I select "Connect to an existing database file" in the Database Wizard
    And I select "Text" in the dropdown listbox and click "Next"
    And I click "Browse" and select the folder containing the CSV file(s) and click "OK"
    And I check the option "Comma separated value files (*.csv)" and click "Finish"
    And I save the database as an odb file
    Then the database file should be saved successfully
    And the "Create Table in Design View" and "Use Wizard to Create Table" tasks should be disabled
    And the Description area should be empty
    And all CSV tables should be listed in the Tables zone
    And a snapshot of the table should be listed for each table in the Preview zone
    And the Status bar should display "Database type: Text" along with the correct path, user, and IP information

# Source: AOOTest-1762_Existing_SpreadSheet_Table.html
Feature: Existing Spreadsheet Table Database Connection

Scenario: Verify connectivity and UI behavior for an existing spreadsheet database
Given JRE is properly installed
When I launch AOO and click Database
And in Database Wizard, I select "Connect to an existing database file"
And I select "Spreadsheet" in the dropdown listbox
And I click "Next"
And I click "Browse" and select the folder containing the spreadsheet file
And I check the option "SpreadSheet files"
And I click "Finish"
And I save the project as an odb file
Then the "Create Table in Design View" and "Use Wizard to Create Table" tasks should be disabled
And the description field should be empty
And all spreadsheet tables should be listed in the Tables zone
And a snapshot of the table should be visible in the Preview zone for each table
And the status bar should display correct database type, path, and user information

Scenario: Verify alignment attributes when opening an Excel file in AOO
Given a sample spreadsheet file "MS2007FFCSC_CellStyle_Alignment.xlsx" exists
When I open the file in MS Excel 2007
And I open the same file in AOO
Then the alignment attributes and display in AOO should be the same as in MS Excel 2007

