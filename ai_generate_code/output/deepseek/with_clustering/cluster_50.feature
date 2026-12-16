# Cluster: 50
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Apply and modify text cell number format codes

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Apply customized number format code with color sections
    Given a decimal is entered into a cell and the cell is selected
    When the Format Cells dialog is opened and the Numbers tab is activated
    Then the category should be General by default and the Format code field should be disabled
    When the category is changed
    Then the default format in the format list should be selected and the related format code should display in the Format code field
    When "<format_code>" is entered into the Format code field
    Then the customized format code should be entered and the preview should update properly
    When the format code is confirmed as not duplicated with any pre-defined one and Add is clicked
    Then the new format should be added into the format list of the related category
    When OK is clicked
    Then the new format should be properly applied
    When steps 2 to 7 are repeated several times
    Then the results should be consistent
    When a decimal is entered into a cell and the cell is selected
    And a customized format is applied via the dialog
    Then the specific format should be properly applied
    When steps 9 and 10 are repeated several times
    Then the results should be consistent
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly and customized format codes should not be removed on undo
    When the file is saved and closed
    And the file is reopened
    Then the file should be saved properly

    Examples:
      | format_code                  |
      | #.00;(RED)-#.00;(BLUE)0.00   |

  Scenario Outline: Apply customized number format code using decimal place placeholders
    Given a decimal is entered into a cell and the cell is selected
    When the Format Cells dialog is opened and the Numbers tab is activated
    Then the category should be General by default and the Format code field should be disabled
    When the category is changed
    Then the default format in the format list should be selected and the related format code should display in the Format code field
    When "<format_code>" is entered into the Format code field using #, 0, and ? placeholders
    Then the customized format code should be entered and the preview should update properly
    When the format code is confirmed as not duplicated with any pre-defined one and Add is clicked
    Then the new format should be added into the format list of the related category
    When OK is clicked
    Then the new format should be properly applied
    When steps 2 to 7 are repeated several times
    Then the results should be consistent
    When a decimal is entered into a cell and the cell is selected
    And a customized format is applied via the dialog
    Then the specific format should be properly applied
    When steps 9 and 10 are repeated several times
    Then the results should be consistent
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly and customized format codes should not be removed on undo
    When the file is saved and closed
    And the file is reopened
    Then the file should be saved properly

    Examples:
      | format_code       |
      | ####.#;-000.0     |
      | #.000             |
      | #.0#              |
      | # ???/???         |
      | #.##;(0.##);0.0   |

  Scenario Outline: Apply customized number format code using native characters
    Given a decimal is entered into a cell and the cell is selected
    When the Format Cells dialog is opened and the Numbers tab is activated
    Then the category should be General by default and the Format code field should be disabled
    When the category is changed
    Then the default format in the format list should be selected and the related format code should display in the Format code field
    When "<format_code>" is entered into the Format code field to display numbers using native characters
    Then the customized format code should be entered and the preview should update properly
    When the format code is confirmed as not duplicated with any pre-defined one and Add is clicked
    Then the new format should be added into the format list of the related category
    When OK is clicked
    Then the new format should be properly applied
    When steps 2 to 7 are repeated several times
    Then the results should be consistent
    When a decimal is entered into a cell and the cell is selected
    And a customized format is applied via the dialog
    Then the specific format should be properly applied
    When steps 9 and 10 are repeated several times
    Then the results should be consistent
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly and customized format codes should not be removed on undo
    When the file is saved and closed
    And the file is reopened
    Then the file should be saved properly

    Examples:
      | format_code              |
      | (NatNum1)0.00            |
      | (NatNum1)($-411)0.00     |