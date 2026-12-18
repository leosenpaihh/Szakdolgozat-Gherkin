# Csoport: 61
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html

Feature: Existing Text and Spreadsheet Database Connection

  Scenario Outline: Connect to an existing database file and verify wizard behavior
    Given AOO is launched and Database is clicked
    When the option "Connect to an existing database file" is checked
    And "<databaseType>" is selected in the dropdown listbox
    And Next is clicked
    And Browse is clicked and the folder containing "<fileType>" files is selected and OK is clicked
    And the option "<fileOption>" is checked
    And Finish is clicked
    And the file is saved as an odb file
    Then it is saved successfully
    And the Tasks zone shows "Create Table in Design View" and "Use Wizard to Create Table" as disabled
    And the Description zone contains nothing
    And the Tables zone lists all <tableType> tables
    And the Preview zone shows a snapshot of the table when Document is selected
    And the Status bar shows the database type, database file path, user as none, and IP as none

    Examples:
      | databaseType | fileType  | fileOption                              | tableType   |
      | Text         | csv       | 'Comma separated value' files (*.csv)   | csv         |
      | Spreadsheet  | Worksheet | 'SpreadSheet' files                     | spreadsheet |

  Scenario: Verify alignment display of OOXML spreadsheet matches MS Excel
    Given the sample document MS2007FFCSC_CellStyle_Alignment.xlsx is opened in MS Excel 2007
    When the document is opened in AOO
    Then it opens successfully
    And the alignment attributes display the same between MS Excel and AOO Calc
