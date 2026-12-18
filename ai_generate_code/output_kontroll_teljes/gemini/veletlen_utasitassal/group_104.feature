# Csoport: 104
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Apache OpenOffice Functionality Tests

  Scenario: Calculate Subtotals using Max function
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    When I select the cell range for subtotals
    And I click "Data -> Subtotals"
    And I select "Max" in the "Use function" box
    And I click "OK"
    Then the subtotal result is displayed in hierarchy
    And the cell formula contains "SUBTOTAL(4,...)"

  Scenario: Edit Input Fields in read-only mode
    Given I launch AOO
    And I create a new input field and insert it into a document
    And I save the document as an .odt file
    And I change the file property to read-only
    When I open the document in read-only mode
    And I edit the input fields
    Then I am able to edit the input fields
    And the field shadings are visible

  Scenario: Support for regular expressions in Spreadsheet MATCH formula
    Given I launch AOO
    And I open a spreadsheet sample file
    When I verify formulas containing wildcards "*", "?", "^", "$", "+", ".", "\", "(", ")", "{", "|", "}"
    Then the formulas work correctly as expected
    And saving the file as an Excel file is not supported

  Scenario: Perform Subtotals on multiple ranges
    Given I launch the application
    And I create a new spreadsheet document
    And I insert multiple ranges of data
    When I select a cell range
    And I perform a subtotal
    And I select another cell range
    And I perform a subtotal
    Then the subtotal results are displayed in hierarchy
    And the layered bar on the left side is shown correctly

  Scenario Outline: Set table background graphic with various positions
    Given I open AOO
    And I create a new writer document
    When I insert a table
    And I set the table background graphic to <position>
    And I save the document to .odt, close it, and reopen it
    Then the table background graphic setting is maintained
    And I close AOO

    Examples:
      | position             |
      | position_left bottom |
      | position_left middle |
      | position_left top    |
      | position_middle middle|
      | position_middle top  |
      | position_middle bottom|
      | position_right top   |
      | position_right middle|
      | position_right bottom|
      | area                 |
      | title                |
