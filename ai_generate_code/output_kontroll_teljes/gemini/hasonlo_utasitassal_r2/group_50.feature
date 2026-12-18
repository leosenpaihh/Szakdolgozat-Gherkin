# Csoport: 50
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html

Feature: Spreadsheet Cell Number Formatting

  Background:
    Given A new spreadsheet is created

  Scenario Outline: Verify application and persistence of custom number formats
    Given A decimal value is entered into a cell
    When The user opens the Format Cells dialog and selects the Numbers tab
    And The category is changed to select a default format
    And The user enters a custom "<format_code>" into the Format code field
    And The customized format is added to the list and applied
    Then The specific format should be properly applied to the cell
    And Undo and redo operations should not remove the customized format code
    And The file should be saved and reopened with the format applied correctly

    Examples:
      | format_code                 |
      | #.00;(RED)-#.00;(BLUE)0.00  |
      | ####.#;-000.0               |
      | (NatNum1)($-411)0.00        |
