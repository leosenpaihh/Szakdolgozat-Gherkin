# Csoport: 50
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html

Feature: Verify Cell Properties for Number Format Codes

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Apply and modify number format codes
    When <action>
    Then <expected_result>

  Examples:
    | action                                                                                   | expected_result                                                                       |
    | Enter a decimal into one cell, then select the cell.                                   |                                                                                       |
    | Enter 'Format Cells' dialog and active Numbers tab.                                    | Category should be General as default, and Format code field is disabled.            |
    | Change category.                                                                        | Category is changed, default format in format list is selected, and related format code displays in Format code field. |
    | Enter your format code (including specific colors) into Format code field.             | Customized format code is entered, and preview in preview field should update properly. |
    | Make sure the customized format code is not duplicated with any pre-defined one, and click Add button. | New format is added into format list of related category.                            |
    | Click OK button.                                                                        | New format should be properly applied.                                               |
    | Repeat steps 2 to 7 several times.                                                     | Ditto.                                                                                |
    | Apply a customized format via dialog.                                                  | Specific format should be properly applied.                                          |
    | Repeat steps 9 and 10 several times.                                                   | Ditto.                                                                                |
    | Undo several times, then redo several times.                                           | Undo and redo should perform properly. Customized format codes should not be removed when perform undo. |
    | Save and close file.                                                                    |                                                                                       |
    | Open the file.                                                                         | File should be saved properly.                                                       |

  Scenario Outline: Display numbers using native characters
    When <action>
    Then <expected_result>

  Examples:
    | action                                                                                   | expected_result                                                                       |
    | Enter a decimal into one cell, then select the cell.                                   |                                                                                       |
    | Enter 'Format Cells' dialog and active Numbers tab.                                    | Category should be General as default, and Format code field is disabled.            |
    | Change category.                                                                        | Category is changed, default format in format list is selected, and related format code displays in Format code field. |
    | Enter your format code (display number using native characters) into Format code field. | Customized format code is entered, and preview in preview field should update properly. |
    | Make sure the customized format code is not duplicated with any pre-defined one, and click Add button. | New format is added into format list of related category.                            |
    | Click OK button.                                                                        | New format should be properly applied.                                               |
    | Repeat steps 2 to 7 several times.                                                     | Ditto.                                                                                |
    | Apply a customized format via dialog.                                                  | Specific format should be properly applied.                                          |
    | Repeat steps 9 and 10 several times.                                                   | Ditto.                                                                                |
    | Undo several times, then redo several times.                                           | Undo and redo should perform properly. Customized format codes should not be removed when perform undo. |
    | Save and close file.                                                                    |                                                                                       |
    | Open the file.                                                                         | File should be saved properly.                                                       |
