# Csoport: 23
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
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
    And Chose item via Main Menu-Insert-Titles...
    Then The dialog 'Titles' show up correctly

  Scenario: Format Title Dialog Borders
    When Input 'This case' in the input field 'Title'
    And Press push button 'OK'
    Then The dialog closed correctly
    When Pick up the new created title, and right click on it
    Then The context menu show up correctly
    When Chose item 'Format Title...'
    Then The dialog 'Main Title' show up correctly
    When switch to tab page 'Borders'
    And Chose '2 dots 1 dash' in list box 'Style'
    And Chose 'Yellow Green 3' in color picker
    And Input '0.3' in Spin box 'Width'
    And Input '50%' in Spin box 'Transparency'
    And Press push button 'Reset'
    Then All the changes given in step 5-8 should be discard
    When Repeat step 8-12
    And Press push button 'OK'
    Then The dialog 'Main Title' closed correctly
    When Chose item via Main Menu-Layout-Format Selection...
    Then The Dialog 'Main Title' should be show up correctly
    When Press push button 'Cancel'
    Then The dialog 'Main Title' closed correctly

  Scenario: Format Title Dialog Font
    When Input 'This case' in the input field 'X axis'
    And Press push button 'OK'
    Then The dialog closed correctly
    When Pick up the new created title, and right click on it
    Then The context menu show up correctly
    When Chose item 'Format Title...'
    Then The dialog 'X Axis Title' show up correctly
    When Switch to tab page 'Font'
    And Chose 'Candara' in list box 'Font'
    And Chose 'Bold Italic' in list box 'Style'
    And Chose '15' in the list box 'Size'
    And Press push button 'Reset'
    Then All the changes given in step 9-11 should be discard
    When Repeat step 9-11
    And Press push button 'OK'
    Then The dialog 'X Axis Title' closed correctly
    When Chose item via Main Menu-Format-Format Selection...
    Then The Dialog 'X Axis Title' should be show up correctly
    When Press push button 'Cancel'
    Then The dialog 'X Axis Title' closed correctly

  Scenario: Format Title Dialog Transparency
    When Input 'This case' in the input field 'Y axis'
    And Press push button 'OK'
    Then The dialog closed correctly
    When Pick up the new created title, and right click on it
    Then The context menu show up correctly
    When Chose item 'Format Title...'
    Then The dialog 'Y Axis Title' show up correctly
    When Chose tab page 'Area'
    And Chose any item in the list box 'Fill' except 'none'
    And Switch to tab page 'Transparency'
    And Chose combo box 'Transparency'
    Then The spin box after it should be enabled
    When Input 75% inside the spin box
    And Press push button 'Reset'
    Then The Combo box selection restore to 'No transparency'
    When Chose 'Radial' in list box 'Type'
    And Select '15%' in the list box 'Center X'
    And Select '30%' in the list box 'Cewnt Y'
    And Select '10%' in the list box 'Border'
    And Select '50%' in the list box 'Start value'
    And Select '0%' in the list box 'End value'
    And Press push button 'OK'
    Then The dialog 'Y Axis Title' closed correctly
    When Chose item via Main Menu-Format-Format Selection...
    Then The Dialog 'Y Axis Title' should be show up correctly
    When Press push button 'Cancel'
    Then The dialog 'Y Axis Title' closed correctly

  Scenario: Format Title Dialog Font Effects
    When Input 'This case' in the input field 'Y axis'
    And Press push button 'OK'
    Then The dialog closed correctly
    When Pick up the new created title, and right click on it
    Then The context menu show up correctly
    When Chose item 'Format Title...'
    Then The dialog 'Y Axis Title' show up correctly
    When Switch to tab page 'Font Effects'
    And Select 'Yellow Green 3' in color picker 'Font Color'
    And Select 'Dash' in List box 'Overlining'
    Then The Color picker 'Overline color' should be enabled
    When Select 'Pink 3' in color picker 'Overline Color'
    And Select 'Bold' in list box 'Strike through'
    And Select 'Long Dash' in the list box 'Underlining'
    Then The Color picker 'Underline color' should be enabled
    When Select 'Purple' in the color picker 'Underline color'
    And Press push button 'Reset'
    Then All the modifications in step 9-14 were disabled
    When Repeat step 9-14
    And Press push button 'OK'
    Then The dialog 'Y Axis Title' closed correctly
    When Chose item via Main Menu-Format-Format Selection...
    Then The Dialog 'Y Axis Title' should be show up correctly
    When Press push button 'Cancel'
    Then The dialog 'Y Axis Title' closed correctly

  Scenario: Format Title Dialog Alignment
    When Input 'This case' in the input field 'X axis' in Secondary Axes
    And Press push button 'OK'
    Then The dialog closed correctly
    When Pick up the new created title, and right click on it
    Then The context menu show up correctly
    When Chose item 'Format Title...'
    Then The dialog 'Secondary X Axis Title' show up correctly
    When switch to tab page 'Alignment'
    And Input '135' in the spin box 'Degrees'
    And Press push button 'Reset'
    Then The modification in step 9 was dropped
    When Check the check box 'Vertically stacked'
    And Press push button 'OK'
    Then The dialog 'Secondary X Axis Title' closed correctly
    When Chose item via Main Menu-Format-Format Selection...
    Then The Dialog 'Secondary X Axis Title' should be show up correctly
    When Press push button 'Cancel'
    Then The dialog 'Secondary X Axis Title' closed correctly

  Scenario: Format Title Dialog Area
    When Input 'This case' in the input field 'SubTitle'
    And Press push button 'OK'
    Then The dialog closed correctly
    When Pick up the new created title, and right click on it
    Then The context menu show up correctly
    When Chose item 'Format Title...'
    Then The dialog 'Subtitle' show up correctly
    When switch to tab page 'Area'
    And Chose 'Color' in the list box in group 'Fill'
    Then A color picker of area show up correctly
    When Chose 'Yellow Green 3' in color picker
    And Press push button 'Reset'
    Then The list box restore to 'none'
    When Chose 'Hatching' in the list box in group 'Fill'
    Then The hatching list box show up correctly
    When Select item 'Blue crossed 45 degrees'
    And Check the check box 'Background color'
    Then the color picker below the check box was enabled
    When select 'Turquoise 2' in the color picker
    And Press push button 'OK'
    Then The dialog 'Subtitle' closed correctly
    When Chose item via Main Menu-Format-Format Selection...
    Then The Dialog 'Subtitle' should be show up correctly
    When Press push button 'Cancel'
    Then The dialog 'Subtitle' closed correctly
