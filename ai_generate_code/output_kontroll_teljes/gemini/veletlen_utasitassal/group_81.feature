# Csoport: 81
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html

Feature: Spreadsheet Number Formatting and Writer Chart Title Formatting

  Background:
    Given a new spreadsheet document is created

  Scenario Outline: Apply customized number format code including native characters
    Given a decimal value is entered into a cell
    When the user opens the Format Cells dialog
    And the user selects the Numbers tab
    And the user changes the category and enters a custom format code "<format_code>"
    And the user adds the format code and applies it
    Then the cell displays the number using the applied "<format_code>"
    And the format code is preserved after undo and redo operations
    And the format is preserved after saving and reopening the file

    Examples:
      | format_code |
      | (NatNum1)($-411)0.00 |
      | ####.#;-000.0 |
      | #.000 |
      | #.0# |
      | # ???/??? |
      | #.##;(0.##);0.0 |

  Scenario: Format Chart Title Font Effects
    Given a new text document is created
    And a chart is inserted into the document
    When the user inserts a title for the Y axis
    And the user opens the Format Title dialog for the Y axis
    And the user switches to the Font Effects tab
    And the user sets Font Color to "Yellow Green 3"
    And the user sets Overlining to "Dash" and Overline Color to "Pink 3"
    And the user sets Strike through to "Bold"
    And the user sets Underlining to "Long Dash" and Underline color to "Purple"
    And the user presses the Reset button
    And the user repeats the Font Effects settings
    And the user presses the OK button
    Then the Y axis title reflects the selected font effects
    When the user selects Format Selection from the menu
    And the user presses the Cancel button
    Then the dialog closes without applying changes
