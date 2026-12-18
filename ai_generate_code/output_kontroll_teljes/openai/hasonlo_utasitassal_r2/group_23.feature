# Csoport: 23
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html

Feature: Writer Chart Title Format Dialog

  Background:
    Given New a Text Document
    And Create a chart with any type in the new created document
    And Chose item via Main Menu-)Insert-)Titles...
    Then The dialog 'Titles' show up correctly

  Scenario Outline: Format Title Dialog Interaction
    When Input '<inputText>' in the input field '<field>'
    And Press push button 'OK'
    Then The dialog closed correctly
    And Pick up the new created title, and right click on it
    And The context menu show up correctly
    And Chose item 'Format Title...'
    Then The dialog '<dialogTitle>' show up correctly
    When Switch to tab page '<tabPage>'
    And <additionalSteps>
    And Press push button 'Reset'
    Then <resetAssert>
    And Repeat <repeatSteps>
    And Press push button 'OK'
    Then The dialog '<dialogTitle>' closed correctly
    And Chose item via Main Menu-)Format-)Format Selection...
    Then The Dialog '<dialogTitle>' should be show up correctly
    And Press push button 'Cancel'
    Then The dialog '<dialogTitle>' closed correctly

  Examples:
    | inputText        | field            | dialogTitle          | tabPage             | additionalSteps                                                                                 | resetAssert                                             | repeatSteps                           |
    | This case        | Title            | Main Title           | Borders             | Chose '2 dots 1 dash' in list box 'Style'         | All the changes given in step 5-8 should be discard  | Repeat step 8-12                     |
    | This case        | X axis           | X Axis Title         | Font                | Chose 'Candara' in list box 'Font'                   | All the changes given in step 9-11 should be discard | Repeat step 9-11                     |
    | This case        | Y axis           | Y Axis Title         | Transparency         | Chose combo box 'Transparency', Input 75% inside the spin box | The Combo box selection restore to 'No transparency' | Repeat step 10-16                    |
    | This case        | Y axis           | Y Axis Title         | Font Effects         | Select 'Yellow Green 3' in color picker 'Font Color' | All the modifications in step 9-14 were disabled      | Repeat step 9-14                     |
    | This case        | X axis           | Secondary X Axis Title | Alignment            | Input '135' in the spin box 'Degrees'               | The modification in step 9 was dropped                 | Check the check box 'Vertically stacked'   |
    | This case        | SubTitle         | Subtitle             | Area                 | Chose 'Color' in the list box in group 'Fill'       | The list box restore to 'none'                        | Select item 'Blue crossed 45 degrees' |
