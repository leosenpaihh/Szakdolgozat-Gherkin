# Csoport: 61
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html

Feature: OpenOffice Database and Spreadsheet Integration

  Scenario: Connect to an existing Text CSV database
    Given I launch AOO and click Database
    When I select Connect to an existing database file and choose Text in the dropdown listbox
    And I click Next and browse to select the folder containing csv files
    And I check Comma separated value files (*.csv) and click Finish
    And I save the file as an odb file
    Then the file should save successfully
    And the Tasks zone items Create Table in Design View and Use Wizard to Create Table should be disabled
    And the Description should be empty
    And all csv tables should be listed in the Tables zone
    And a snapshot of each table should be visible in the Preview zone
    And the Status bar should display Database type as Text

  Scenario: Connect to an existing Spreadsheet database
    Given I launch AOO and click Database
    When I select Connect to an existing database file and choose Spreadsheet in the dropdown listbox
    And I click Next and browse to select the folder containing Spreadsheet files
    And I check SpreadSheet files and click Finish
    And I save the file as an odb file
    Then the file should save successfully
    And the Tasks zone items Create Table in Design View and Use Wizard to Create Table should be disabled
    And the Description should be empty
    And all spreadsheet tables should be listed in the Tables zone
    And a snapshot of each table should be visible in the Preview zone

  Scenario: Verify spreadsheet alignment compatibility between MS Excel 2007 and AOO Calc
    Given I have a JRE properly installed
    And I open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx in MS Excel 2007
    When I open the same document in AOO
    Then the document should open successfully
    And the alignment attributes displayed in AOO Calc should match the display in MS Excel 2007
