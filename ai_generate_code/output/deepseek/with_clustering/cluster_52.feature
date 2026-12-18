# Cluster: 52
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Cell Properties Numbers Formatting

  Scenario: Apply and modify date number format
    Given a new spreadsheet is created
    When a number is entered into a cell and the cell is selected
    And the Format Cells dialog is opened on the Numbers tab
    Then the default category is General
    And all other controls in the dialog are grayed out
    When the category is changed to Date
    Then the category is changed, the default date format is selected, and the preview field updates properly
    When the OK button is clicked
    Then the default date format is applied properly
    When steps 3 to 5 are repeated several times with other format options selected
    Then the specific date format is applied properly
    When a number is entered into another cell and steps 3 to 5 are repeated
    Then the same behavior is observed
    When both cells are selected and the Format Cells dialog is opened on the Numbers tab
    Then the category is General once the date formats of the two cells are different
    When the category is changed to Date, a format is specified, and OK is clicked
    Then the specific date format is applied to the selected cells
    When undo and redo are performed several times
    Then undo and redo perform properly
    When the file is saved and closed, then reopened
    Then the file is saved properly

  Scenario: Apply and modify language number format
    Given a new spreadsheet is created
    When a decimal is entered into a cell and the cell is selected
    And the Format Cells dialog is opened on the Numbers tab
    Then the default category is General
    When the category is changed
    Then the language list is enabled and the default format is selected
    When an option is selected from the language list
    Then the language is changed, the available formats update, and the default format is selected
    When an option is selected from the format list
    Then the specific format is selected and the preview field updates properly
    When steps 5 and 6 are repeated several times
    Then the same behavior is observed
    When steps 4 to 7 are repeated several times
    Then the same behavior is observed
    When the OK button is clicked
    Then the specific format is applied properly
    When steps 2 to 9 are repeated several times
    Then the same behavior is observed
    When undo and redo are performed several times
    Then undo and redo perform properly
    When the file is saved and closed, then reopened
    Then the file is saved properly

  Scenario: Apply and modify percent number format
    Given a new spreadsheet is created
    When a decimal is entered into a cell and the cell is selected
    And the Format Cells dialog is opened on the Numbers tab
    Then the default category is General
    When the category is changed to Percent
    Then the category is changed, the default percent format is selected, and the preview field updates properly
    When the OK button is clicked
    Then the default percent format is applied properly
    When steps 3 to 5 are repeated several times with other format options selected
    Then the specific percent format is applied properly
    When a decimal is entered into another cell and steps 3 to 5 are repeated
    Then the same behavior is observed
    When both cells are selected and the Format Cells dialog is opened on the Numbers tab
    Then the category is General once the percent formats of the two cells are different
    When the category is changed to Percent, a format is specified, and OK is clicked
    Then the specific percent format is applied to the selected cells
    When undo and redo are performed several times
    Then undo and redo perform properly
    When the file is saved and closed, then reopened
    Then the file is saved properly