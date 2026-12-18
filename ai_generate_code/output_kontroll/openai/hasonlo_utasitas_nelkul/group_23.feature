# Csoport: 23
# Feltetel: hasonlo_utasitas_nelkul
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
    When a chart of any type is created in the new document
    And the item is chosen via Main Menu-)Insert-)Titles...
    
  Scenario: Test Chart Title Borders
    Then the dialog 'Titles' shows up correctly
    And input 'This case' in the input field 'Title'
    And press push button 'OK'
    Then the dialog closed correctly
    And pick up the new created title, and right click on it
    Then the context menu shows up correctly
    And choose item 'Format Title...'
    Then the dialog 'Main Title' shows up correctly
    And switch to tab page 'Borders'
    And choose '2 dots 1 dash' in list box 'Style'
    And choose 'Yellow Green 3' in color picker
    And input '0.3' in Spin box 'Width'
    And input '50%' in Spin box 'Transparency'
    And press push button 'Reset'
    Then all the changes from steps 5-8 should be discarded
    And repeat steps 8-12
    And press push button 'OK'
    Then the dialog 'Main Title' closed correctly
    And choose item via Main Menu-)Layout-)Format Selection...
    Then the dialog 'Main Title' should show up correctly
    And press push button 'Cancel'
    Then the dialog 'Main Title' closed correctly

  Scenario: Test Chart Title Font
    Then the dialog 'Titles' shows up correctly
    And input 'This case' in the input field 'X axis'
    And press push button 'OK'
    Then the dialog closed correctly
    And pick up the new created title, and right click on it
    Then the context menu shows up correctly
    And choose item 'Format Title...'
    Then the dialog 'X Axis Title' shows up correctly
    And switch to tab page 'Font'
    And choose 'Candara' in list box 'Font'
    And choose 'Bold Italic' in list box 'Style'
    And choose '15' in the list box 'Size'
    And press push button 'Reset'
    Then all the changes from steps 9-11 should be discarded
    And repeat steps 9-11
    And press push button 'OK'
    Then the dialog 'X Axis Title' closed correctly
    And choose item via Main Menu-)Format-)Format Selection...
    Then the dialog 'X Axis Title' should show up correctly
    And press push button 'Cancel'
    Then the dialog 'X Axis Title' closed correctly

  Scenario: Test Chart Title Transparency
    Then the dialog 'Titles' shows up correctly
    And input 'This case' in the input field 'Y axis'
    And press push button 'OK'
    Then the dialog closed correctly
    And pick up the new created title, and right click on it
    Then the context menu shows up correctly
    And choose item 'Format Title...'
    Then the dialog 'Y Axis Title' shows up correctly
    And choose tab page 'Area'
    And choose any item in the list box 'Fill' except 'none'
    And switch to tab page 'Transparency'
    And choose combo box 'Transparency'
    Then the spin box after it should be enabled
    And input 75% inside the spin box
    And press push button 'Reset'
    Then the combo box selection restores to 'No transparency'
    And choose 'Radial' in list box 'Type'
    And select '15%' in the list box 'Center X'
    And select '30%' in the list box 'Cewnt Y'
    And select '10%' in the list box 'Border'
    And select '50%' in the list box 'Start value'
    And select '0%' in the list box 'End value'
    And press push button 'OK'
    Then the dialog 'Y Axis Title' closed correctly
    And choose item via Main Menu-)Format-)Format Selection...
    Then the dialog 'Y Axis Title' should show up correctly
    And press push button 'Cancel'
    Then the dialog 'Y Axis Title' closed correctly

  Scenario: Test Chart Title Font Effects
    Then the dialog 'Titles' shows up correctly
    And input 'This case' in the input field 'Y axis'
    And press push button 'OK'
    Then the dialog closed correctly
    And pick up the new created title, and right click on it
    Then the context menu shows up correctly
    And choose item 'Format Title...'
    Then the dialog 'Y Axis Title' shows up correctly
    And switch to tab page 'Font Effects'
    And select 'Yellow Green 3' in color picker 'Font Color'
    And select 'Dash' in List box 'Overlining'
    Then the color picker 'Overline color' should be enabled
    And select 'Pink 3' in color picker 'Overline Color'
    And select 'Bold' in list box 'Strike through'
    And select 'Long Dash' in the list box 'Underlining'
    Then the color picker 'Underline color' should be enabled
    And select 'Purple' in the color picker 'Underline color'
    And press push button 'Reset'
    Then all the modifications from steps 9-14 were disabled
    And repeat steps 9-14
    And press push button 'OK'
    Then the dialog 'Y Axis Title' closed correctly
    And choose item via Main Menu-)Format-)Format Selection...
    Then the dialog 'Y Axis Title' should show up correctly
    And press push button 'Cancel'
    Then the dialog 'Y Axis Title' closed correctly

  Scenario: Test Chart Title Alignment
    Then the dialog 'Titles' shows up correctly
    And input 'This case' in the input field 'X axis' in Secondary Axes
    And press push button 'OK'
    Then the dialog closed correctly
    And pick up the new created title, and right click on it
    Then the context menu shows up correctly
    And choose item 'Format Title...'
    Then the dialog 'Secondary X Axis Title' shows up correctly
    And switch to tab page 'Alignment'
    And input '135' in the spin box 'Degrees'
    And press push button 'Reset'
    Then the modification from step 9 was dropped
    And check the check box 'Vertically stacked'
    And press push button 'OK'
    Then the dialog 'Secondary X Axis Title' closed correctly
    And choose item via Main Menu-)Format-)Format Selection...
    Then the dialog 'Secondary X Axis Title' should show up correctly
    And press push button 'Cancel'
    Then the dialog 'Secondary X Axis Title' closed correctly

  Scenario: Test Chart Title Area
    Then the dialog 'Titles' shows up correctly
    And input 'This case' in the input field 'SubTitle'
    And press push button 'OK'
    Then the dialog closed correctly
    And pick up the new created title, and right click on it
    Then the context menu shows up correctly
    And choose item 'Format Title...'
    Then the dialog 'Subtitle' shows up correctly
    And switch to tab page 'Area'
    And choose 'Color' in the list box in group 'Fill'
    Then a color picker of area shows up correctly
    And choose 'Yellow Green 3' in color picker
    And press push button 'Reset'
    Then the list box restores to 'none'
    And choose 'Hatching' in the list box in group 'Fill'
    Then the hatching list box shows up correctly
    And select item 'Blue crossed 45 degrees'
    And check the check box 'Background color'
    Then the color picker below the check box is enabled
    And select 'Turquoise 2' in the color picker
    And press push button 'OK'
    Then the dialog 'Subtitle' closed correctly
    And choose item via Main Menu-)Format-)Format Selection...
    Then the dialog 'Subtitle' should show up correctly
    And press push button 'Cancel'
    Then the dialog 'Subtitle' closed correctly
