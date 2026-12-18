# Cluster: 52
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
Feature: Verify that text cell properties can be applied and modified properly for numbers and date

  Scenario: Apply and modify date format cell properties
    Given a new spreadsheet is created
    When I input a number into one cell and select the cell
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General as default
    And all other controls in the dialog should be grayed out when category is General
    When I change the category to Date
    Then the category is changed and the default date format is selected and the preview in the preview field should update properly
    When I click the OK button
    Then the default date format should be applied properly
    When I repeat steps 3 to 5 several times and select some other options in the Format list
    Then the specific date format should be applied properly
    When I input a number into another cell and repeat steps 3 to 5
    Then the specific date format should be applied properly
    When I select the two cells mentioned in steps 2 and 7
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General once date formats of two cells are different
    When I change the category to Date and specify a format and click the OK button
    Then the specific date format should be applied to the selected cells
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then the file should be saved properly

# Source: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
Feature: Verify text cell properties numbers language

  Scenario: Apply and modify number language cell properties
    Given a new spreadsheet is created
    When I input a decimal into one cell
    And I select the cell
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General by default
    And all other controls in the dialog are grayed out when category is General
    When I change the category
    Then the Language list is enabled
    And the default format is selected
    When I select an option from the Language list
    Then the language is changed
    And the available formats in the format list should update
    And the default format is selected
    When I select an option from the format list
    Then the specific format is selected
    And the preview in the preview field should update properly
    When I repeat selecting from the Language list and format list several times
    Then the behavior should be consistent
    When I repeat changing the category through clicking OK several times
    Then the specific format should be applied properly
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then the file should be saved properly

# Source: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html
Feature: Apply and modify text cell properties for numbers in percent format

Scenario: Verify percent format can be applied and modified properly
Given a new spreadsheet is created
When a decimal is entered into one cell and the cell is selected
And the Format Cells dialog is opened and the Numbers tab is active
Then the Category should be General as default
When the category is changed to Percent
Then the category is changed and the default percent format is selected and the preview field updates properly
When the OK button is clicked
Then the default percent format should be applied properly
When steps 3 to 5 are repeated several times with other options selected in the Format list
Then the specific percent format should be applied properly
When a decimal is entered into another cell and steps 3 to 5 are repeated
Then the specific percent format should be applied properly
When both cells are selected
And the Format Cells dialog is opened and the Numbers tab is active
Then the Category should be General once the percent formats of the two cells are different
When the category is changed to Percent and a format is specified and OK is clicked
Then the specific percent format should be applied to the selected cells
When undo is performed several times and then redo is performed several times
Then undo and redo should perform properly
When the file is saved and closed
And the file is opened
Then the file should be saved properly

