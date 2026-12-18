# Csoport: 50
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html

Feature: Cell Properties Number Format Code

  Background:
    Given a new spreadsheet is created
    And a decimal is entered into one cell and the cell is selected
    When the 'Format Cells' dialog is opened and the Numbers tab is active
    Then the category should be General as default and the Format code field is disabled

  Scenario Outline: Applying and managing customized number format codes
    When the category is changed
    Then the category is changed, the default format in the format list is selected, and the related format code displays in the Format code field
    When the format code "<format_code>" is entered into the Format code field
    Then the customized format code is entered and the preview in the preview field updates properly
    When the customized format code is confirmed as not duplicated with any pre-defined one and the Add button is clicked
    Then the new format is added into the format list of the related category
    When the OK button is clicked
    Then the new format is properly applied
    When the above steps are repeated several times
    Then the results are consistent
    When a decimal is entered into one cell and the cell is selected
    And a customized format is applied via the dialog
    Then the specific format is properly applied
    When the apply steps are repeated several times
    Then the results are consistent
    When undo is performed several times and then redo several times
    Then undo and redo perform properly and customized format codes are not removed when undo is performed
    When the file is saved and closed
    And the file is reopened
    Then the file is saved properly

    Examples:
      | format_code |
      | #.00;(RED)-#.00;(BLUE)0.00 |
      | ####.#;-000.0 |
      | #.000 |
      | #.0# |
      | # ???/??? |
      | #.##;(0.##);0.0 |
      | (NatNum1)($-411)0.00 |
