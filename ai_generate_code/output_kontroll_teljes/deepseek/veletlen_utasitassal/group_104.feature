# Csoport: 104
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Data Subtotals Function Max

  Scenario: Calculate subtotals using Max function and verify SUBTOTAL formula
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data for subtotals:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    When I select the cell range that I want to calculate subtotals for
    And I click Data-Subtotals
    Then the Subtotal dialog appears with the current tab page set to 1st Group
    And the Group by combo box uses the first column label as its default value
    When I select a label of a column containing numbers or characters in the Group by combo box
    And I select a check box of column labels to subtotal in the Calculate subtotals for box
    And I select the function Max in the Use function box
    And I click OK
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then a formula =SUBTOTAL(4,...) is shown in the formula bar

Feature: Input Field Editing in Read-Only Mode

  Background:
    Given I open AOO Writer

  Scenario: Edit input fields in read-only mode
    When I create a new field via Create-Field-Others, switch to the Functions tab, select Input field in the Type list, type the text to display as a help tip, click Insert, and click OK
    Then the reference is inserted in the frame successfully
    When I save the document as an odt file and change the file property to read-only
    And I open the document in read-only mode and edit input fields
    Then editing of Input Fields is enabled in read-only mode
    When I check the field shadings for Input Fields
    Then the field shadings for Input Fields are visible in read-only mode

Feature: Spreadsheet Regular Expression Meta Characters with MATCH

  Scenario: Verify meta characters work correctly in MATCH formulas
    Given I launch the AOO application
    Then AOO launched successfully
    When I open the ods sample file with AOO
    Then the sample file loads successfully
    When I check the actual results
    Then formulas with wildcard meta characters, ?, ^, $, +, ., \, (, (, {, |, ), ), } work correctly as expected
    When I save the sample file as an Excel file
    Then it is not supported

Feature: Data Subtotals on Multiple Ranges

  Scenario: Perform subtotals on more than one range of data
    Given I launch the application
    And I create a new spreadsheet document
    And I insert more than one range of data in one sheet for subtotals:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    When I select a cell range to calculate subtotals for and click Data-Subtotals and do subtotal
    Then the subtotal result is displayed in hierarchy according to the option specified
    When I select another cell range
    And I repeat the subtotal operation
    Then the subtotal result is displayed in hierarchy according to the option specified
    When I check the layered bar on the left side
    Then the layered bar is shown correctly

Feature: Table Background Graphic

  Scenario: Set table background with graphic and preserve settings on save and reopen
    Given I open AOO
    When I create a new writer document
    Then the new document is created successfully
    When I insert a table and set a table background with graphic with graphic location type position_left bottom
    Then the setting is applied successfully
    When I repeat the table background graphic setting 10 times, changing graphic location each time to position_left middle, position_left top, position_middle middle, position_middle top, position_middle bottom, position_right top, position_right middle, position_right bottom, area, and title
    Then the setting is applied successfully each time
    When I save to odt, close and reopen to check the 11 tables background graphic settings
    Then the tables background graphic settings are the same as before saving
    When I close AOO
    Then AOO closes successfully
