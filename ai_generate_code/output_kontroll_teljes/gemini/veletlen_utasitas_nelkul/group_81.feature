# Csoport: 81
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html

Feature: Extend Text Cell Properties and Chart Title Font Effects

  Scenario: Verify application of native character number formats in spreadsheet cells
    Given a new spreadsheet is created
    When I enter a decimal into a cell and select it
    And I open the Format Cells dialog and activate the Numbers tab
    And I change the category to enable the Format code field
    And I enter a format code using native character modifiers like (NatNum1)
    And I add the customized format code and click OK
    Then the specific format should be properly applied
    And undo and redo should work without removing the customized format codes
    And the file can be saved and reopened with the format applied

  Scenario Outline: Verify modification of chart title font effects
    Given a new text document is created
    And a chart is created in the document
    When I insert a title via Main Menu
    And I open the Format Title dialog for the Y axis
    And I switch to the Font Effects tab
    And I select <font_color> in Font Color
    And I select <overline_style> in Overlining
    And I select <overline_color> in Overline Color
    And I select <strikethrough_style> in Strike through
    And I select <underline_style> in Underlining
    And I select <underline_color> in Underline color
    And I press OK
    Then the dialog closes and the title formatting is applied

    Examples:
      | font_color    | overline_style | overline_color | strikethrough_style | underline_style | underline_color |
      | Yellow Green 3 | Dash           | Pink 3         | Bold                | Long Dash       | Purple          |

  Scenario: Verify reset functionality in chart title format dialog
    Given the Format Title dialog for the Y axis is open
    When I modify font effects including color and line styles
    And I press the Reset button
    Then all modifications should be reverted to their previous state
