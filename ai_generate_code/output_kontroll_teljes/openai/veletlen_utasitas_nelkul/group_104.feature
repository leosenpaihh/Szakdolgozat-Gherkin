# Csoport: 104
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Data Subtotals Functionality

  Scenario: Calculate maximum subtotals
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data for subtotals:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data' and then 'Subtotals'
    Then the 'Subtotal' dialog appears
    And I select the label of a column which contains numbers
    And I select a check box of the column labels that I want to subtotal
    And I select the function 'Max'
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And I click the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(4,...) shown in the formula bar

  Scenario: Subtotals on multiple ranges
    Given I launch the application
    And I create a new spreadsheet document
    And I insert more than one range of data for subtotals
    When I select a cell range that I want to calculate subtotals for
    And I click 'Data' and then 'Subtotals'
    Then the subtotal result is displayed in hierarchy according to the option specified
    When I select another cell range
    And I repeat the previous step
    Then the subtotal result is displayed in hierarchy according to the option specified
    And I check the layered bar on the left side
    Then it is shown correctly

Feature: Input Fields in Read-Only Mode

  Scenario: Edit input fields in read-only mode
    Given I open AOO
    When I create a new field using "Create->Field->Others..."
    And I switch to Functions Tab
    And I select "Input field" in the Type list
    And I type the text for the help tip
    And I click Insert button
    And I click OK button
    Then the reference is inserted successfully
    When I save the document as an .odt file and change its property to read-only
    Then I open the document
    And I attempt to edit input fields
    Then I am able to edit input fields in read-only mode
    And I check the field shadings for Input Fields
    Then the field shadings are visible in read-only mode

Feature: Meta Character for Spreadsheet Regular Expressions

  Scenario: Validate spreadsheet regular expression functionality
    Given I launch AOO application
    When I open the ods sample file
    Then the sample file should be loaded successfully
    When I check the actual results
    Then formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly
    When I save the sample file as an Excel file
    Then it should not support saving

Feature: Table Background Graphic Settings

  Scenario: Set table background with graphic
    Given I open AOO
    When I create a new writer document
    Then it is created successfully
    When I insert a table and set the background with graphic at position_left bottom
    Then the setting is successful
    When I repeat the previous step for 10 times with different graphic locations
    Then all settings are successful
    When I save to .odt, close, and reopen to check the 11 tables background graphic setting
    Then the tables background graphic settings are the same as before
    When I close AOO
    Then it closes successfully
