# Csoport: 104
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Data Subtotals Function Max

  Scenario: Calculate subtotals using Max function
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data for Subtotals:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    When I select the cell range that I want to calculate subtotals for
    And I click Data - Subtotals
    Then the Subtotal dialog appears
    And the current tab page is 1st Group
    And the Group by combo box uses the first column label as its default value
    When I select the label of a column containing numbers or characters to group the data in the Group by combo box
    And I select a check box of the column labels that I want to subtotal in the Calculate subtotals for box
    And I select the function Max in the Use function box
    And I click the OK button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(4,...) shown in the formula bar

  Scenario: In-place editing of Input Fields is allowed when the document is in read-only mode
    Given I open AOO
    When I start AOO Writer
    Then it starts successfully
    When I create a new field by Create - Field - Others, switch to Functions Tab, select Input field in the Type list area, type the text that I want to display as a help tip when I rest the mouse pointer over the field, click Insert button, and click OK button
    Then the reference is inserted in Frame successfully
    When I save as an .odt file and change the file property to read-only
    And I open the document in read-only mode
    And I edit input fields
    Then editing of Input Fields is enabled in read-only mode
    When I check the field shadings for Input Fields
    Then the field shadings for Input Fields are also visible in read-only mode

  Scenario: Meta character for Spreadsheet regular expression MATCH
    Given I launch the AOO application
    Then AOO is launched successfully
    When I open the ods sample file with AOO
    Then the sample file is loaded successfully
    When I check actual results
    Then formulas with wildcard characters '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' work correctly as expected
    When I save the sample file as an Excel file
    Then it is not supported

  Scenario: Do subtotals on multiple ranges
    Given I launch the application
    And I create a new spreadsheet document
    And I insert more than one range of data in one sheet for Subtotals with the following data:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    When I select a cell range that I want to calculate subtotals for
    And I click Data - Subtotals and do subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    When I select another cell range
    And I repeat the subtotal operation
    Then the subtotal result is displayed in hierarchy according to the option specified
    When I check the layered bar on the left side
    Then it is shown correctly

  Scenario: Set table background with graphic
    Given I open AOO
    When I create a new writer document
    Then it is created successfully
    When I insert a table and set a table background with graphic and set graphic location type as position_left bottom
    Then the setting is successful
    When I repeat the previous step 10 times and change the graphic location as position_left middle, position_left top, position_middle middle, position_middle top, position_middle bottom, position_right top, position_right middle, position_right bottom, area, title each time
    Then the setting is successful
    When I save to odt, close, and reopen to check the 11 tables background graphic settings
    Then the table background graphic settings are the same as in the previous step
    When I close AOO
    Then it closes successfully
