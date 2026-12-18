# Csoport: 23
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html

Feature: Writer Chart Title Formatting

  Background:
    Given a new text document
    And a chart is created in the document
    And the user opens the Titles dialog via Main Menu Insert Titles
    And the user inputs "This case" in the title field and confirms with OK

  Scenario Outline: Format Chart Titles
    When the user selects the title and opens Format Title from the context menu
    And the user switches to the <Tab> tab
    And the user performs <ActionSteps>
    And the user presses Reset
    And the user performs <ActionSteps>
    And the user presses OK
    Then the dialog closes
    When the user opens Format Selection via Main Menu Format
    Then the dialog should show up
    And the user presses Cancel
    And the dialog closes

    Examples:
      | Tab       | ActionSteps                                                                                                                                                                                                                         |
      | Borders   | set Style to '2 dots 1 dash', color to 'Yellow Green 3', Width to '0.3', Transparency to '50%'                                                                                                                                      |
      | Font      | set Font to 'Candara', Style to 'Bold Italic', Size to '15'                                                                                                                                                                         |
      | Alignment | set Degrees to '135', check 'Vertically stacked'                                                                                                                                                                                    |
      | Area      | set Fill to 'Color' and color to 'Yellow Green 3'; set Fill to 'Hatching', style to 'Blue crossed 45 degrees', check 'Background color' and set color to 'Turquoise 2'                                                              |

  Scenario: Format Chart Title Transparency
    When the user selects the title and opens Format Title from the context menu
    And the user switches to the Area tab
    And the user selects a Fill item
    And the user switches to the Transparency tab
    And the user selects Transparency combo box
    And the user inputs 75% in the spin box
    And the user presses Reset
    Then the transparency selection restores to 'No transparency'
    When the user selects 'Radial' in Type
    And the user selects '15%' in Center X, '30%' in Center Y, '10%' in Border, '50%' in Start value, '0%' in End value
    And the user presses OK
    Then the dialog closes
    When the user opens Format Selection via Main Menu Format
    Then the dialog should show up
    And the user presses Cancel

  Scenario: Format Chart Title Font Effects
    When the user selects the title and opens Format Title from the context menu
    And the user switches to the Font Effects tab
    And the user selects 'Yellow Green 3' in Font Color
    And the user selects 'Dash' in Overlining and 'Pink 3' in Overline color
    And the user selects 'Bold' in Strike through
    And the user selects 'Long Dash' in Underlining and 'Purple' in Underline color
    And the user presses Reset
    And the user selects 'Yellow Green 3' in Font Color
    And the user selects 'Dash' in Overlining and 'Pink 3' in Overline color
    And the user selects 'Bold' in Strike through
    And the user selects 'Long Dash' in Underlining and 'Purple' in Underline color
    And the user presses OK
    Then the dialog closes
    When the user opens Format Selection via Main Menu Format
    Then the dialog should show up
    And the user presses Cancel
