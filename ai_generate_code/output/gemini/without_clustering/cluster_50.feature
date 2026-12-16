# Cluster: 50
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
Feature: Verify custom number format codes with colors and placeholders in cell properties

Background:
Given a new spreadsheet is created

Scenario Outline: Apply and verify custom number format codes
Given I enter a decimal value into a cell
And I select the cell
When I open the Format Cells dialog and navigate to the Numbers tab
Then the Category should be General by default and the Format code field should be disabled
When I change the category
Then the category is changed and the default format code is displayed
When I enter the format code "<format_code>" in the Format code field
Then the preview should update properly
And I add the custom format code to the format list
And I click OK
Then the format "<format_code>" is properly applied to the cell

Examples:
| format_code |
| #.00;(RED)-#.00;(BLUE)0.00 |
| ####.#;-000.0 |
| #.000 |
| #.0# |
| # ???/??? |
| #.##;(0.##);0.0 |

Scenario: Verify undo and redo functionality for custom format codes
Given I have applied a customized format via the Format Cells dialog
When I perform several undo actions
And I perform several redo actions
Then the custom format codes should persist and not be removed

Scenario: Verify file persistence for custom formats
Given I have applied a customized format to a cell
When I save and close the file
And I open the file
Then the cell should retain the applied customized format

# Source: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
Feature: Extend Text Cell Properties Numbers Format Code Decimal Places

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify customized number format code application
    Given a decimal value is entered into a cell
    And the user opens the Format Cells dialog and selects the Numbers tab
    When the user changes the category
    And the user enters the format code "<format_code>" into the Format code field
    And the user adds the format code to the list
    And the user clicks the OK button
    Then the value should be displayed as "<expected_result>"

    Examples:
      | format_code | expected_result |
      | ####.#;-000.0 | 3456.8 |
      | ####.#;-000.0 | 20 |
      | ####.#;-000.0 | -001.0 |
      | ####.#;-000.0 | -12345.2 |
      | #.000 | 9.900 |
      | #.000 | 10.235 |
      | #.0# | 3.0 |
      | #.0# | 1234.57 |
      | # ???/??? | 5 3/4 |
      | # ???/??? | 6 3/10 |
      | #.##;(0.##);0.0 | .5 |
      | #.##;(0.##);0.0 | 10.2 |
      | #.##;(0.##);0.0 | (0.5) |
      | #.##;(0.##);0.0 | (3.) |
      | #.##;(0.##);0.0 | 0.0 |

  Scenario: Verify undo and redo functionality for customized format codes
    Given the user has applied multiple customized format codes
    When the user performs undo several times
    And the user performs redo several times
    Then the customized format codes should persist
    And the file should be saved and reopened successfully

# Source: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
Feature: Extend Text Cell Properties Numbers Format code Use native characters

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify application and modification of number format codes with native characters
    Given a decimal value is entered into a cell
    When the user enters the Format Cells dialog and activates the Numbers tab
    And the user changes the category
    And the user enters the customized format code "<format_code>" into the Format code field
    And the user adds the format code to the list
    And the user clicks OK
    Then the cell should display the value according to the format "<format_code>"

    Examples:
      | format_code            |
      | (NatNum1)($-411)0.00   |
      | ####.#;-000.0          |
      | #.000                  |
      | #.0#                   |
      | # ???/???              |
      | #.##;(0.##);0.0        |

  Scenario: Verify undo and redo functionality for customized format codes
    Given the user has applied several customized format codes
    When the user performs undo several times
    And the user performs redo several times
    Then the customized format codes should persist

  Scenario: Verify saving and reloading of file with customized format codes
    Given the user has applied customized format codes to cells
    When the user saves and closes the file
    And the user opens the file
    Then the file should be saved and displayed properly with the customized formats

