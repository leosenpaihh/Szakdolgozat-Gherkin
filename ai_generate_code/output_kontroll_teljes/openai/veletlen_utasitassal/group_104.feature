# Csoport: 104
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Spreadsheet and Document Functionality Testing

  Background:
    Given the application is launched

  Scenario Outline: Data subtotals functionality
    Given a new spreadsheet document is created
    And the following data is inserted for subtotals:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    When I select the cell range to calculate subtotals
    And I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    And the first column label is selected in the 'Group by' combo box
    And I select the column labels to subtotal
    And I select the function 'Max'
    And I click 'OK'
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    And I click the cell with the subtotal result
    Then there is a formula =SUBTOTAL(4,...) shown in the formula bar

  Scenario: In-place editing of input fields in read-only mode
    Given AOO is open
    When I create a new field with a help tip
    Then the reference is inserted in Frame successfully
    And I save the document as .odt and change file property to read-only
    When I open the document in read-only mode and edit input fields
    Then I am able to edit input fields in read-only mode
    And the field shadings for input fields are visible in read-only mode

  Scenario Outline: Regular expression with meta characters
    Given the AOO application is launched
    When I open sample file
    Then the sample file should be loaded successfully
    And formulas with wildcard characters can work correctly
    When I save the sample file as an Excel file
    Then it should not support

  Scenario Outline: Subtotals on multiple ranges
    Given a new spreadsheet document is created
    And more than one range of data is inserted for subtotals
    When I select a cell range to calculate subtotals
    And I click 'Data - Subtotals'
    Then the subtotal result is displayed in hierarchy according to the option specified
    When I select another cell range
    And I repeat the subtotal process
    Then the subtotal result is displayed in hierarchy according to the option specified
    And the layered bar on the left side is shown correctly

  Scenario: Table background with graphic
    Given a new writer document is created
    When I insert a table and set a background graphic with position set to left bottom
    Then the setting is successful
    When I repeat setting backgrounds for different positions
    Then all settings are successful
    When I save to .odt, close and reopen the document
    Then the tables background graphic setting remains the same
    When I close AOO
    Then it closes successfully
