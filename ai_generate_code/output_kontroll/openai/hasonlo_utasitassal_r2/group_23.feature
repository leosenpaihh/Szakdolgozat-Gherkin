# Csoport: 23
# Feltetel: hasonlo_utasitassal_r2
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
    And I create a chart with any type in the newly created document
    And I choose item via Main Menu-)Insert-)Titles...
    
  Scenario Outline: Verify dialog functionality and options
    When I input '<input_value>' in the input field '<field_name>'
    And I press push button 'OK'
    Then the dialog closes correctly
    And I pick up the newly created title and right click on it
    And the context menu shows up correctly
    And I choose item 'Format Title...'
    Then the dialog '<dialog_name>' shows up correctly
    When I switch to tab page '<tab_name>'
    <steps>
    Then I press push button 'OK'
    And the dialog '<dialog_name>' closes correctly
    And I choose item via Main Menu-)Format-)Format Selection...
    Then the Dialog '<dialog_name>' should show up correctly
    And I press push button 'Cancel'
    And the dialog '<dialog_name>' closes correctly

  Examples:
    | input_value        | field_name      | dialog_name          | tab_name      | steps                                                                                                |
    | This case         | Title           | Titles               | Borders       | When I choose '2 dots 1 dash' in list box 'Style'      | 
    |                   |                  |                       |               | And I choose 'Yellow Green 3' in color picker            |
    |                   |                  |                       |               | And I input '0.3' in Spin box 'Width'                   |
    |                   |                  |                       |               | And I input '50%' in Spin box 'Transparency'             |
    |                   |                  |                       |               | And I press push button 'Reset'                          |
    |                   |                  |                       |               | And I repeat steps 8-12                                 |
    | This case         | X axis          | X Axis Title         | Font          | When I choose 'Candara' in list box 'Font'              |
    |                   |                  |                       |               | And I choose 'Bold Italic' in list box 'Style'         |
    |                   |                  |                       |               | And I choose '15' in the list box 'Size'                |
    |                   |                  |                       |               | And I press push button 'Reset'                         |
    | This case         | Y axis          | Y Axis Title         | Transparency   | When I choose combo box 'Transparency'                  |
    |                   |                  |                       |               | And I input '75%' inside the spin box                    |
    |                   |                  |                       |               | And I choose 'Radial' in list box 'Type'                |
    |                   |                  |                       |               | And I select '15%' in the list box 'Center X'           |
    |                   |                  |                       |               | And I select '30%' in the list box 'Center Y'           |
    |                   |                  |                       |               | And I select '10%' in the list box 'Border'             |
    |                   |                  |                       |               | And I select '50%' in the list box 'Start value'        |
    |                   |                  |                       |               | And I select '0%' in the list box 'End value'          |
    | This case         | Y axis          | Y Axis Title         | Font Effects   | When I select 'Yellow Green 3' in color picker 'Font Color' |
    |                   |                  |                       |               | And I select 'Dash' in List box 'Overlining'            |
    |                   |                  |                       |               | And I select 'Pink 3' in color picker 'Overline Color'  |
    |                   |                  |                       |               | And I select 'Bold' in list box 'Strike through'        |
    |                   |                  |                       |               | And I select 'Long Dash' in the list box 'Underlining'  |
    |                   |                  |                       |               | And I select 'Purple' in the color picker 'Underline color' |
    | This case         | X axis          | Secondary X Axis Title| Alignment       | When I input '135' in the spin box 'Degrees'           |
    |                   |                  |                       |               | And I check the check box 'Vertically stacked'          |
    | This case         | SubTitle        | Subtitle             | Area           | When I choose 'Color' in the list box in group 'Fill'   |
    |                   |                  |                       |               | And I choose 'Yellow Green 3' in the color picker       |
    |                   |                  |                       |               | And I choose 'Hatching' in the list box in group 'Fill'  |
    |                   |                  |                       |               | And I select item 'Blue crossed 45 degrees'             |
    |                   |                  |                       |               | And I check the check box 'Background color'            |
    |                   |                  |                       |               | And I select 'Turquoise 2' in the color picker          |
