# Csoport: 138
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
# Teszt: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html

Feature: Cell number formatting properties

  Background:
    Given a new spreadsheet is created
    And numbers including positive, negative, whole number, and decimal values are entered into some cells
    And the cells are selected
    And the Format Cells dialog is opened with the Numbers tab active

  Scenario: Negative numbers red option availability by category
    Then the Category should be General by default
    And the Negative numbers red checkbox should be disabled
    When the category is changed several times
    Then the Negative numbers red checkbox is enabled only when the category is Number, Percent, or Currency
    And when the category is Currency, the Negative numbers red checkbox is checked by default

  Scenario Outline: Apply negative numbers red formatting
    When the category is set to <category>
    Then the default format in the format list is selected
    And the Negative numbers red checkbox is enabled
    When the Negative numbers red checkbox is checked
    Then the preview field updates properly
    When the OK button is clicked
    Then the specified number format is applied properly
    And negative numbers display in red
    When some cells are selected and the Negative numbers red checkbox is unchecked in the dialog
    Then the selected negative numbers display in the default color

    Examples:
      | category |
      | Number   |
      | Percent  |
      | Currency |

  Scenario: Undo and redo negative numbers red formatting
    Given the Negative numbers red formatting has been applied
    When undo is performed several times
    Then the formatting changes are reverted properly
    When redo is performed several times
    Then the formatting changes are reapplied properly

  Scenario: Save and reopen file with negative numbers red formatting
    Given the Negative numbers red formatting has been applied
    When the file is saved and closed
    And the file is reopened
    Then the file is saved properly

  Scenario: Thousands separator option availability by category
    Then the Category should be General by default
    And the Thousands separator checkbox should be disabled
    When the category is changed several times
    Then the Thousands separator checkbox is enabled only when the category is Number, Percent, or Currency
    And when the category is Currency, the Thousands separator checkbox is checked by default

  Scenario Outline: Apply thousands separator formatting
    When the category is set to <category>
    Then the default format in the format list is selected
    And the Thousands separator checkbox is enabled depending on the default format
    When the Thousands separator checkbox is checked
    Then the preview field updates properly
    When the OK button is clicked
    Then the specified number format is applied properly
    And a proper separator is inserted between thousands depending on language settings
    When some cells are selected and the Thousands separator checkbox is unchecked in the dialog
    Then the separators should not be removed

    Examples:
      | category |
      | Number   |
      | Percent  |
      | Currency |

  Scenario: Undo and redo thousands separator formatting
    Given the Thousands separator formatting has been applied
    When undo is performed several times
    Then the formatting changes are reverted properly
    When redo is performed several times
    Then the formatting changes are reapplied properly

  Scenario: Save and reopen file with thousands separator formatting
    Given the Thousands separator formatting has been applied
    When the file is saved and closed
    And the file is reopened
    Then the file is saved properly
