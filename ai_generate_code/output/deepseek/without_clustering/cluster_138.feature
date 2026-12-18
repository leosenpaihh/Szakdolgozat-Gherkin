# Cluster: 138
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
Feature: Apply and modify text cell properties for numbers with negative numbers in red

  Scenario: Verify negative numbers red option for number categories
    Given a new spreadsheet is created
    When numbers including positive, negative, whole number, and decimal are input into some cells and the cells are selected
    And the Format Cells dialog is opened and the Numbers tab is activated
    Then the category should be General by default and the Negative numbers red check box should be disabled
    When the category is changed several times
    Then the Negative numbers red check box is enabled only when the category is Number, Percent, or Currency
    When the category is changed to Number, Percent, or Currency
    Then the category is changed, the default format in the format list is selected, and the Negative numbers red check box is enabled
    When the Negative numbers red check box is checked
    Then the check box is checked and the preview in the preview field updates properly
    When the OK button is clicked
    Then the specified number format is applied properly and negative numbers display in red
    When some cells are selected and the Negative numbers red check box is unchecked in the dialog
    Then the selected negative numbers display in the default color
    When steps 2 to 8 are repeated several times with different categories Number, Percent, and Currency
    Then the results are the same
    When undo is performed several times and redo is performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is opened
    Then the file is saved properly

# Source: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html
Feature: Verify text cell properties for numbers with thousands separator

  Scenario: Apply and modify thousands separator for number formats
    Given a new spreadsheet is created
    When numbers are entered into some cells and the cells are selected
    And the Format Cells dialog is opened and the Numbers tab is activated
    Then the Category should be General by default
    And the Thousands separator check box should be disabled
    When the category is changed several times
    Then the Thousands separator check box is enabled only when the category is Number, Percent, or Currency
    When the category is changed to Number, Percent, or Currency
    Then the category is changed and the default format in the format list is selected
    And the Thousands separator check box is enabled depending on the default format
    When the Thousands separator check box is checked
    Then the check box is checked and the preview in the preview field updates properly
    When the OK button is clicked
    Then the specified number format is applied properly with the proper separator inserted between thousands
    When some cells are selected and the Thousands separator check box is unchecked in the dialog
    Then separators should not be removed
    When steps 2 to 8 are repeated several times with different categories (Number, Percent, Currency)
    Then the results should be the same
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is opened
    Then the file should be saved properly

