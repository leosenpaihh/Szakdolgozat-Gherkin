# Csoport: 61
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html

Feature: Connect to existing database files

  Background:
    Given I launch AOO and click Database

  Scenario Outline: Connect to existing database file
    When I select "Connect to an existing database file"
    And I select "<database_type>" from the dropdown listbox
    And I click "Next"
    And I browse and select the folder containing "<file_type>" files
    And I check the option for "<file_type>" and click "Finish"
    Then the database should save as an odb file successfully
    And the "Create Table in Design View" and "Use Wizard to Create Table" tasks should be disabled
    And the Description zone should be empty
    And all tables should be listed in the Tables zone
    And a snapshot of the table should be visible in the Preview zone
    And the Status bar should display correct database information

    Examples:
      | database_type | file_type |
      | Text          | .csv      |
      | Spreadsheet   | .ods      |

  Scenario: Verify spreadsheet alignment compatibility
    Given JRE is properly installed
    When I open the document "MS2007FFCSC_CellStyle_Alignment.xlsx" in MS Excel 2007
    And I open the same document in AOO Calc
    Then the alignment attributes should display the same in both applications
