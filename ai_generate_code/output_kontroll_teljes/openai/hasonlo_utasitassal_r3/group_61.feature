# Csoport: 61
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html

Feature: Database Connection with CSV and Spreadsheet

  Scenario Outline: Connect to an existing database and verify details
    Given I launch AOO and click Database
    And I check option "Connect to an existing database file" and select "<database_type>" in dropdown listbox, then click "Next"
    And I click "Browse" and select folder where <file_type> file(s) are located and click OK
    And I check option "<file_option>" and click Finish
    And I save it as an odb file
    Then I check Tasks zone and verify task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    And I check Description and find it empty
    And I check Tables zone and confirm all <file_type> tables are listed
    And I check Preview zone and select Document to see a snapshot of each table
    And I check Status bar for database type "Text"; database name/database file path: "<file_path>"; User: none; IP: none

  Examples:
    | database_type | file_type   | file_option                               | file_path                      |
    | Text          | csv         | 'Comma separated value files (*.csv)'    | C:\\text (for example)        |
    | Spreadsheet   | spreadsheet | 'Spreadsheet files'                       | C:\\text (for example)        |

  Scenario: Verify alignment attributes between MS Excel and AOO Calc
    Given I open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx from svn
    When I open it in AOO
    Then it can be opened successfully
    And I check the alignment attributes to see display in step 2 is the same with display in step 1
    And it displays the same between MS Excel and AOO Calc
