# Cluster: 61
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-1761_Existing_Text_DB_CSV_Table.html
Feature: Editing and Saving Text CSV with Spreadsheet

  Background:
    Given I have launched AOO

  Scenario: Edit and save one or more text CSV files
    When I click on Database
    And I choose "Connect to an existing database file" and select "Text" in the dropdown listbox
    And I click "Next"
    And I click "Browse" and select the folder where the CSV file(s) are located
    And I click OK
    And I check the option "Comma separated value files (*.csv)"
    And I click Finish
    And I save the file as an odb
    Then the file should be saved successfully
    And I check the Tasks zone
    Then the task items "Create Table in Design View" and "Use Wizard to Create Table" should be disabled
    And I check the Description
    Then there should be nothing in it
    And I check the Tables zone
    Then all CSV tables should be listed
    And I check the Preview zone
    Then a snapshot of the table should be listed for each table
    And I check the Status bar
    Then the Database type should be "Text"
    And the Database name/database file path should be "C:\\text(for example)"
    And the User should be "none"
    And the IP should be "none"

# Source: AOOTest-1762_Existing_SpreadSheet_Table.html
Feature: Open and Verify Spreadsheet in AOO

  Background:
    Given JRE is properly installed

  Scenario: Launch AOO and connect to an existing spreadsheet
    When I launch AOO and click Database
    And I check option "Connect to an existing database file" and select "Spreadsheet" in dropdown listbox
    And I click "Next"
    And I click "Browse" and select the folder where Spreadsheet file(s) are located and click OK
    And I check option "Spreadsheet files" and click Finish
    And I save it as an odb file
    Then I check Tasks zone
    And the task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    Then I check Description
    And it should be empty
    Then I check Tables zone
    And all csv tables are listed 
    Then I check Preview zone
    And select Document, a snapshot of table is listed for each table
    Then I check Status bar
    And it displays "Database type: Text; Database name/database file path: C:\\text; User: none; IP: none"

  Scenario: Verify alignment attributes in MS Excel and AOO
    Given I open the sample document "MS2007FFCSC_CellStyle_Alignment.xlsx" from svn in MS Excel 2007
    When I open it in AOO
    Then it can be opened successfully
    And I check the following alignment attributes in step 1 and step 2
    And the display in step 2 is the same as display in step 1

