# Csoport: 61
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html

Feature: Database Connection and Table Verification

  Background:
    Given the user has AOO installed
    And the user has a valid database file

  Scenario Outline: Connect to existing text database and verify tables
    When the user launches AOO and clicks Database
    And in Database Wizard, checks option "Connect to an existing database file" and selects "<database_type>" from dropdown listbox
    And clicks "Next"
    And clicks "Browse" and selects folder where "<file_extension>" file(s) are located and clicks OK
    And checks option "<file_option>" and clicks Finish
    And saves it as an odb file
    Then the file is saved successfully
    And checks Tasks zone
    And checks Description
    And checks Tables zone
    And checks Preview zone
    And checks Status bar

  Examples:
    | database_type | file_extension | file_option                        |
    | Text          | csv            | 'Comma separated value files (*.csv)' |
    | Spreadsheet   | xls            | 'Spreadsheet files'               |
  
  Scenario: Open spreadsheet in AOO and verify alignment
    Given the user opens the sample document MS2007FFCSC_CellStyle_Alignment.xlsx from the specified SVN link
    When the user opens it in AOO
    Then it can be opened successfully
    And the user verifies the following alignment attributes to ensure the display in AOO is the same as in MS Excel
