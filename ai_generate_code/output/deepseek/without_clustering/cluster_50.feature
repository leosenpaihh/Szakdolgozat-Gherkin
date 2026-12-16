# Cluster: 50
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
Feature: Verify text cell properties for numbers format code with colors

  Scenario: Apply and modify number format codes with colors in cell properties
    Given a new spreadsheet is created
    When a decimal is entered into one cell and the cell is selected
    And the Format Cells dialog is opened and the Numbers tab is activated
    Then the category should be General by default and the Format code field should be disabled
    When the category is changed
    Then the category is changed, the default format in the format list is selected, and the related format code displays in the Format code field
    When a customized format code including specific colors is entered into the Format code field
    Then the customized format code is entered and the preview in the preview field updates properly
    When the customized format code is confirmed to not duplicate any pre-defined format and the Add button is clicked
    Then the new format is added into the format list of the related category
    When the OK button is clicked
    Then the new format is properly applied
    When steps 2 to 7 are repeated several times
    Then the same results occur each time
    When a decimal is entered into one cell and the cell is selected
    And a customized format is applied via the dialog
    Then the specific format is properly applied
    When steps 9 and 10 are repeated several times
    Then the same results occur each time
    When undo is performed several times and then redo is performed several times
    Then undo and redo perform properly and customized format codes are not removed during undo
    When the file is saved and closed
    And the file is reopened
    Then the file is saved properly

# Source: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
Feature: Apply and Modify Number Format Codes in Text Cell Properties

Scenario: Verify customized number format codes can be applied and modified properly
Given a new spreadsheet is created
When a decimal is entered into one cell and the cell is selected
And the Format Cells dialog is opened and the Numbers tab is activated
Then the Category should be General as default and the Format code field is disabled
When the category is changed
Then the category is changed, the default format in the format list is selected, and the related format code displays in the Format code field
When a customized format code using #, 0, or ? is entered into the Format code field
Then the customized format code is entered and the preview in the preview field should update properly
When the customized format code is not duplicated with any pre-defined one and the Add button is clicked
Then the new format is added into the format list of the related category
When the OK button is clicked
Then the new format should be properly applied
When steps 2 to 7 are repeated several times
Then the same results should occur
When a decimal is entered into one cell and the cell is selected
And a customized format is applied via the dialog
Then the specific format should be properly applied
When steps 9 and 10 are repeated several times
Then the same results should occur
When undo is performed several times and then redo several times
Then undo and redo should perform properly and customized format codes should not be removed when performing undo
When the file is saved and closed
And the file is reopened
Then the file should be saved properly

# Source: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
Feature: Extend Text Cell Properties Numbers Format Code Use Native Characters

Scenario: Verify that text cell properties can be applied and modified properly for numbers format code with native characters
Given a new spreadsheet is created
When I enter a decimal into one cell and select the cell
And I open the Format Cells dialog and activate the Numbers tab
Then the Category should be General as default and the Format code field is disabled
When I change the category
Then the category is changed, the default format in the format list is selected, and the related format code displays in the Format code field
When I enter a format code displaying numbers using native characters into the Format code field
Then the customized format code is entered and the preview in the preview field should update properly
When I ensure the customized format code is not duplicated with any pre-defined one and click the Add button
Then the new format is added into the format list of the related category
When I click the OK button
Then the new format should be properly applied
When I repeat the previous steps several times
Then the same results should occur each time
When I enter a decimal into one cell and select the cell
And I apply a customized format via the dialog
Then the specific format should be properly applied
When I repeat the previous steps several times
Then the same results should occur each time
When I undo several times and then redo several times
Then undo and redo should perform properly and customized format codes should not be removed when performing undo
When I save and close the file
And I open the file
Then the file should be saved properly

