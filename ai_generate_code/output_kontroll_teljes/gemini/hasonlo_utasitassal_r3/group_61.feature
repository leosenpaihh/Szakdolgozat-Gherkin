# Csoport: 61
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html

Feature: Connect to existing database files in AOO

  Background:
    Given AOO is launched and Database is clicked

  Scenario Outline: Connect to an existing database file
    When I select "<DatabaseType>" in the database wizard dropdown and click Next
    And I browse to select the folder containing files and click OK
    And I check the option for "<FileType>" files and click Finish
    And I save the file as an odb file
    Then the "Create Table in Design View" and "Use Wizard to Create Table" tasks should be disabled
    And the description should be empty
    And all tables from the files should be listed in the Tables zone
    And a snapshot of the table should be visible in the Preview zone
    And the status bar should display the correct database type, path, user, and IP information

    Examples:
      | DatabaseType | FileType                    |
      | Text         | Comma separated value (*.csv) |
      | Spreadsheet  | SpreadSheet                 |

  Scenario: Verify spreadsheet alignment compatibility
    Given JRE is properly installed
    When I open the document MS2007FFCSC_CellStyle_Alignment.xlsx in MS Excel 2007
    And I open the same document in AOO
    Then the alignment attributes should display the same in AOO Calc as they do in MS Excel 2007
