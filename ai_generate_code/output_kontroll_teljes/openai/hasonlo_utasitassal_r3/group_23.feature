# Csoport: 23
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html

Feature: Chart Title Format Dialog Tests

  Background:
    Given a new text document
    When a chart with any type is created in the new document
    And the item is chosen via Main Menu - Insert - Titles

  Scenario Outline: Test chart title format dialog
    Given <input_text> in the input field '<input_field>'
    When the push button 'OK' is pressed
    Then the dialog closed correctly
    And the new created title is picked up and right clicked
    And the context menu shows up correctly
    When the item 'Format Title...' is chosen
    Then the dialog '<dialog_name>' shows up correctly
    When the tab page '<tab_page>' is switched to
    <actions>
    When the push button 'Reset' is pressed
    Then <reset_validation>
    When the actions are repeated
    When the push button 'OK' is pressed
    Then the dialog '<dialog_name>' closed correctly
    When the item via Main Menu - Format - Format Selection... is chosen
    Then the dialog '<dialog_name>' should be shown up correctly
    When the push button 'Cancel' is pressed
    Then the dialog '<dialog_name>' closed correctly

  Examples:
    | input_text        | input_field | dialog_name         | tab_page        | actions                                                                                                                      | reset_validation                                   |
    | This case         | Title       | Titles              | Borders         | | Chose '2 dots 1 dash' in list box 'Style'   | Chose 'Yellow Green 3' in color picker   | Input '0.3' in Spin box 'Width'           | Input '50%' in Spin box 'Transparency'     | All the changes given in step 5-8 should be discarded      |
    | This case         | X axis      | X Axis Title       | Font            | | Chose 'Candara' in list box 'Font'      | Chose 'Bold Italic' in list box 'Style'      | Chose '15' in the list box 'Size'         | All the changes given in step 9-11 should be discarded     |
    | This case         | Y axis      | Y Axis Title       | Transparency     | | Chose combo box 'Transparency'          | Input 75% inside the spin box                    | The Combo box selection restore to 'No transparency'         |
    | This case         | Y axis      | Y Axis Title       | Font Effects    | | Select 'Yellow Green 3' in color picker 'Font Color' | Select 'Dash' in List box 'Overlining'   | The Color picker 'Overline color' should be enabled       | Select 'Bold' in list box 'Strike through'                     | Select 'Long Dash' in the list box 'Underlining'     | The Color picker 'Underline color' should be enabled         |
    | This case         | X axis      | Secondary X Axis Title  | Alignment      | | Input '135' in the spin box 'Degrees'   | The modification in step 9 was dropped         |
    | This case         | SubTitle     | Subtitle            | Area            | | Chose 'Color' in the list box in group 'Fill'   | Chose 'Yellow Green 3' in color picker           | The list box restore to 'none'                    | Chose 'Hatching' in the list box in group 'Fill'   | The hatching list box shows up correctly                 | Check the check box 'Background color'         | the color picker below the check box was enabled           | Select 'Turquoise 2' in the color picker                 |
