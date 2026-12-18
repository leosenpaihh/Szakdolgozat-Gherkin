# Cluster: 52
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
Feature: Extend Text Cell Properties - Numbers - Date

  Scenario: Verify that text cell properties can be applied or modified for numbers and dates
    Given a new spreadsheet is created
    When I input a number into a cell and select it
    And I open the Format Cells dialog and activate the Numbers tab
    Then the default category should be General
    And all other controls in the dialog should be grayed out
    When I change the category to Date
    Then the category is changed to Date
    And the default date format is selected
    And the preview field updates properly
    When I click the OK button
    Then the default date format should be applied properly
    When I repeat the process selecting other options from the Format list
    Then the specific date format should be applied properly
    When I input a number into another cell and repeat the formatting process
    Then the specific date format should be applied properly
    When I select the two formatted cells
    And I open the Format Cells dialog and activate the Numbers tab
    Then the category should be General
    When I change the category to Date and specify a format
    And I click the OK button
    Then the specific date format should be applied to selected cells
    When I perform undo and redo actions several times
    Then the undo and redo should perform properly
    When I save and close the file
    And I reopen the file
    Then the file should be saved properly

# Source: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
Feature: Verify text cell properties - numbers - language

  Scenario: Verify that number cell properties can be applied and modified
    Given a new spreadsheet is created
    When I input a decimal into a cell and select it
    And I open the Format Cells dialog and navigate to the Numbers tab
    Then the category should be General by default
    And all other controls in the dialog should be grayed out

    When I change the category
    Then the language list should be enabled
    And the default format should be selected

    When I select an option from the language list
    Then the language should be changed
    And the available formats in the format list should update
    And the default format should be selected

    When I select an option from the format list
    Then the specific format should be selected
    And the preview in the preview field should update properly

    When I click the OK button
    Then the specific format should be applied properly

    When I perform undo several times
    And I perform redo several times
    Then undo and redo should perform properly

    When I save and close the file
    And I open the file
    Then the file should be saved properly

# Source: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html
Feature: Extend text cell properties - numbers - percent

  Scenario: Verify that percent cell properties can be applied and modified
    Given a new spreadsheet is created
    When I input a decimal into a cell and select it
    And I open the Format Cells dialog and activate the Numbers tab
    Then the category should be General by default
    And all other controls in the dialog should be grayed out
    When I change the category to Percent
    Then the category is changed
    And the default percent format is selected
    And the preview field updates properly
    When I click the OK button
    Then the default percent format should be applied properly
    When I repeat the steps to select other options in the Format list
    Then the specific percent format should be applied properly
    When I input a decimal into another cell
    And I repeat the steps to apply a percent format
    Then the specific percent format should be applied properly
    When I select the two cells with different percent formats
    And I open the Format Cells dialog and activate the Numbers tab
    Then the category should be General
    When I change the category to Percent and specify a format
    And I click the OK button
    Then the specific percent format should be applied to selected cells
    When I perform undo several times
    And I perform redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then the file should be saved properly

