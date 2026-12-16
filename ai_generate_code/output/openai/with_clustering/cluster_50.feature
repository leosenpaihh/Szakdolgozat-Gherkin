# Cluster: 50
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Extend Text Cell Properties - Number Format Codes

  Background: 
    Given a new spreadsheet is created

  Scenario Outline: Apply and modify number format codes
    When the user enters a decimal into one cell, then selects the cell
    And enters 'Format Cells' dialog and activates Numbers tab
    Then category should be General as default, and Format code field is disabled
    When the user changes category
    Then category is changed, default format in format list is selected, and related format code displays in Format code field
    When the user enters "<format_code>" into Format code field
    Then customized format code is entered, and preview in preview field should update properly
    When the user ensures the customized format code is not duplicated with any pre-defined one, and clicks Add button
    Then new format is added into format list of related category
    When the user clicks OK button
    Then new format should be properly applied
    When the user repeats the previous steps several times
    Then expected results should be achieved

  Examples:
    | format_code                          |
    | #.00;(RED)-#.00;(BLUE)0.00         |
    | ####.#;-000.0                       |
    | #.000                               |
    | #.0#                                 |
    | # ???/???                           |
    | #.##;(0.##);0.0                     |
    | (NatNum1)($-411)0.00                |

  Scenario: Undo and redo operations
    When the user enters a decimal into one cell, then selects the cell
    And applies a customized format via dialog
    Then specific format should be properly applied
    When the user undoes several times, then redoes several times
    Then undo and redo should perform properly, customized format codes should not be removed when perform undo

  Scenario: Save and reopen file
    When the user saves and closes the file
    And opens the file
    Then file should be saved properly