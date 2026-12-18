# Csoport: 50
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html

Feature: Cell Properties Number Format Code Verification

  Background: 
    Given a spreadsheet is created

  Scenario Outline: Verify number format code application
    When <action>
    Then <expected result>
    
  Examples: 
    | action                                                                                                                | expected result                                                                                                            |
    | Enter a decimal into one cell, then select the cell.                                                                  |                                                                                                                            |
    | Enter 'Format Cells' dialog and active Numbers tab.                                                                  | Category should be General as default, and Format code field is disabled.                                                 |
    | Change category.                                                                                                     | Category is changed, default format in format list is selected, and related format code displays in Format code field.    |
    | Enter your format code (including specific colors), into Format code field.                                          | Customized format code is entered, and preview in preview field should update properly.                                    |
    | Make sure the customized format code is not duplicated with any pre-defined one, and click Add button.               | New format is added into format list of related category.                                                                  |
    | Click OK button.                                                                                                     | New format should be properly applied.                                                                                     |
    | Repeat steps 2 to 7 several times.                                                                                   | Ditto.                                                                                                                    |
    | Enter a decimal into one cell, then select the cell.                                                                  |                                                                                                                            |
    | Apply a customized format via dialog.                                                                                 | Specific format should be properly applied.                                                                                 |
    | Repeat steps 9 and 10 several times.                                                                                 | Ditto.                                                                                                                    |
    | Undo several times, then redo several times.                                                                          | Undo and redo should perform properly. Customized format codes should not be removed when perform undo.                    |
    | Save and close file.                                                                                                  |                                                                                                                            |
    | Open the file.                                                                                                        | File should be saved properly.                                                                                             |

  Scenario Outline: Verify number format code for various cases
    Given a format code <format_code>
    When entering the decimal value <decimal_value>
    Then the output should match <output_value>

  Examples:
    | format_code            | decimal_value | output_value                  |
    | #.00;(RED)-#.00;(BLUE)0.00 | 0.325        | 0.33                         |
    | #.##;(0.##);0.0       | 0.5          | .5                           |
    | #.0#                   | 3            | 3.0                          |
    | (NatNum1)($-411)0.00  | 3456.78      | displayed in Japanese Kanji  |
