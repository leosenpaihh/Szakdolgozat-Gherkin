# Csoport: 50
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html

Feature: Spreadsheet Number Format Customization

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify application of customized number formats
    When I enter a decimal value into a cell
    And I navigate to the Format Cells dialog Numbers tab
    And I change the category
    And I enter the format code "<format_code>" into the field
    And I add the format to the list and click OK
    Then the cell should display the value formatted as "<expected_display>"
    And the format should persist after saving and reloading the file
    And undo and redo operations should not remove the customized format

    Examples:
      | format_code | expected_display |
      | #.00;(RED)-#.00;(BLUE)0.00 | Customized color-coded format |
      | ####.#;-000.0 | Specific decimal and sign placeholders |
      | (NatNum1)($-411)0.00 | Native character format |

  Scenario Outline: Verify placeholder behavior for number formats
    When I enter a value "<value>" into a cell
    And I apply the format code "<format_code>"
    Then the cell should display "<expected_result>"

    Examples:
      | format_code | value | expected_result |
      | ####.# | 3456.78 | 3456.8 |
      | -000.0 | -1 | -001.0 |
      | #.000 | 9.9 | 9.900 |
      | #.0# | 3 | 3.0 |
      | # ???/??? | 5.75 | 5 3/4 |
      | #.##;(0.##);0.0 | -0.5 | (0.5) |
