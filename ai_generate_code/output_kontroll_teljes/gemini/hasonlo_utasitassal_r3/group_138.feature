# Csoport: 138
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
# Teszt: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html

Feature: Spreadsheet Cell Number Formatting

  Background:
    Given a new spreadsheet is created
    And numbers are input into cells and selected

  Scenario Outline: Verify Negative Numbers Red property
    When the user enters the Format Cells dialog and activates the Numbers tab
    And changes the category to "<Category>"
    Then the Negative numbers red check box is enabled if the category is Number, Percent, or Currency
    When the user toggles the Negative numbers red check box
    And clicks OK
    Then the negative numbers display in red if the box is checked
    And revert to default color if the box is unchecked
    And undo and redo operations work properly
    And the file can be saved and reopened

    Examples:
      | Category |
      | General  |
      | Number   |
      | Percent  |
      | Currency |

  Scenario Outline: Verify Thousands Separator property
    When the user enters the Format Cells dialog and activates the Numbers tab
    And changes the category to "<Category>"
    Then the Thousands separator check box is enabled if the category is Number, Percent, or Currency
    When the user toggles the Thousands separator check box
    And clicks OK
    Then the thousands separator is applied according to language settings if checked
    And undo and redo operations work properly
    And the file can be saved and reopened

    Examples:
      | Category |
      | General  |
      | Number   |
      | Percent  |
      | Currency |
