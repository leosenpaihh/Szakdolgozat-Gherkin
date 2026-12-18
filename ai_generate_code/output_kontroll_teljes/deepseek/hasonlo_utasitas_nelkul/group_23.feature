# Csoport: 23
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html

Feature: Writer Chart Title Format Dialog Tests

Scenario: AOOTest-648 Writer Chart Title Format DLG Borders
  Given a new Text Document
  When create a chart with any type in the new created document
  And chose item via Main Menu->Insert->Titles...
  Then the dialog 'Titles' show up correctly
  When input 'This case' in the input field 'Title'
  And press push button 'OK'
  Then the dialog closed correctly
  When pick up the new created title, and right click on it
  Then the context menu show up correctly
  When chose item 'Format Title...'
  Then the dialog 'Main Title' show up correctly
  When switch to tab page 'Borders'
  And chose '2 dots 1 dash' in list box 'Style'
  And chose 'Yellow Green 3' in color picker
  And input '0.3' in Spin box 'Width'
  And input '50%' in Spin box 'Transparency'
  And press push button 'Reset'
  Then all the changes given in step 5-8 should be discard
  When repeat step 8-12
  And press push button 'OK'
  Then the dialog 'Main Title' closed correctly
  When chose item via Main Menu->Layout->Format Selection...
  Then the Dialog 'Main Title' should be show up correctly
  When press push button 'Cancel'
  Then the dialog 'Main Title' closed correctly
  And manual importance

Scenario: AOOTest-649 Writer Chart Title Format DLG Font
  Given a new Text Document
  When create a chart with any type in the new created document
  And chose item via Main Menu->Insert->Titles...
  Then the dialog 'Titles' show up correctly
  When input 'This case' in the input field 'X axis'
  And press push button 'OK'
  Then the dialog closed correctly
  When pick up the new created title, and right click on it
  Then the context menu show up correctly
  When chose item 'Format Title...'
  Then the dialog 'X Axis Title' show up correctly
  When switch to tab page 'Font'
  And chose 'Candara' in list box 'Font'
  And chose 'Bold Italic' in list box 'Style'
  And chose '15' in the list box 'Size'
  And press push button 'Reset'
  Then all the changes given in step 9-11 should be discard
  When repeat step 9-11
  And press push button 'OK'
  Then the dialog 'X Axis Title' closed correctly
  When chose item via Main Menu->Format->Format Selection...
  Then the Dialog 'X Axis Title' should be show up correctly
  When press push button 'Cancel'
  Then the dialog 'X Axis Title' closed correctly
  And manual importance

Scenario: AOOTest-651 Writer Chart Title Format DLG Transparency
  Given a new Text Document
  When create a chart with any type in the new created document
  And chose item via Main Menu->Insert->Titles...
  Then the dialog 'Titles' show up correctly
  When input 'This case' in the input field 'Y axis'
  And press push button 'OK'
  Then the dialog closed correctly
  When pick up the new created title, and right click on it
  Then the context menu show up correctly
  When chose item 'Format Title...'
  Then the dialog 'Y Axis Title' show up correctly
  When chose tab page 'Area'
  And chose any item in the list box 'Fill' except 'none'
  And switch to tab page 'Transparency'
  And chose combo box 'Transparency'
  Then the spin box after it should be enabled
  When input 75% inside the spin box
  And press push button 'Reset'
  Then the Combo box selection restore to 'No transparency'
  When chose 'Radial' in list box 'Type'
  And select '15%' in the list box 'Center X'
  And select '30%' in the list box 'Cewnt Y'
  And select '10%' in the list box 'Border'
  And select '50%' in the list box 'Start value'
  And select '0%' in the list box 'End value'
  And press push button 'OK'
  Then the dialog 'Y Axis Title' closed correctly
  When chose item via Main Menu->Format->Format Selection...
  Then the Dialog 'Y Axis Title' should be show up correctly
  When press push button 'Cancel'
  Then the dialog 'Y Axis Title' closed correctly
  And manual importance

Scenario: AOOTest-650 Writer Chart Title Format DLG FontEffects
  Given a new text document
  When create a chart with any type in the new created document
  And chose item via Main Menu->Insert->Titles...
  Then the dialog 'Titles' show up correctly
  When input 'This case' in the input field 'Y axis'
  And press push button 'OK'
  Then the dialog closed correctly
  When pick up the new created title, and right click on it
  Then the context menu show up correctly
  When chose item 'Format Title...'
  Then the dialog 'Y Axis Title' show up correctly
  When switch to tab page 'Font Effects'
  And select 'Yellow Green 3' in color picker 'Font Color'
  And select 'Dash' in List box 'Overlining'
  Then the Color picker 'Overline color' should be enabled
  When select 'Pink 3' in color picker 'Overline Color'
  And select 'Bold' in list box 'Strike through'
  And select 'Long Dash' in the list box 'Underlining'
  Then the Color picker 'Underline color' should be enabled
  When select 'Purple' in the color picker 'Underline color'
  And press push button 'Reset'
  Then all the modifications in step 9-14 were disabled
  When repeat step 9-14
  And press push button 'OK'
  Then the dialog 'Y Axis Title' closed correctly
  When chose item via Main Menu->Format->Format Selection...
  Then the Dialog 'Y Axis Title' should be show up correctly
  When press push button 'Cancel'
  Then the dialog 'Y Axis Title' closed correctly
  And manual importance

Scenario: AOOTest-646 Writer Chart Title Format DLG Alignment
  Given a new Text Document
  When create a chart with any type in the new created document
  And chose item via Main Menu->Insert->Titles...
  Then the dialog 'Titles' show up correctly
  When input 'This case' in the input field 'X axis' in Secondary Axes
  And press push button 'OK'
  Then the dialog closed correctly
  When pick up the new created title, and right click on it
  Then the context menu show up correctly
  When chose item 'Format Title...'
  Then the dialog 'Secondary X Axis Title' show up correctly
  When switch to tab page 'Alignment'
  And input '135' in the spin box 'Degrees'
  And press push button 'Reset'
  Then the modification in step 9 was dropped
  When check the check box 'Vertically stacked'
  And press push button 'OK'
  Then the dialog 'Secondary X Axis Title' closed correctly
  When chose item via Main Menu->Format->Format Selection...
  Then the Dialog 'Secondary X Axis Title' should be show up correctly
  When press push button 'Cancel'
  Then the dialog 'Secondary X Axis Title' closed correctly
  And manual importance

Scenario: AOOTest-647 Writer Chart Title Format DLG Area
  Given a new Text Document
  When create a chart with any type in the new created document
  And chose item via Main Menu->Insert->Titles...
  Then the dialog 'Titles' show up correctly
  When input 'This case' in the input field 'SubTitle'
  And press push button 'OK'
  Then the dialog closed correctly
  When pick up the new created title, and right click on it
  Then the context menu show up correctly
  When chose item 'Format Title...'
  Then the dialog 'Subtitle' show up correctly
  When switch to tab page 'Area'
  And chose 'Color' in the list box in group 'Fill'
  Then a color picker of area show up correctly
  When chose 'Yellow Green 3' in color picker
  And press push button 'Reset'
  Then the list box restore to 'none'
  When chose 'Hatching' in the list box in group 'Fill'
  Then the hatching list box show up correctly
  When select item 'Blue crossed 45 degrees'
  And check the check box 'Background color'
  Then the color picker below the check box was enabled
  When select 'Turquoise 2' in the color picker
  And press push button 'OK'
  Then the dialog 'Subtitle' closed correctly
  When chose item via Main Menu->Format->Format Selection...
  Then the Dialog 'Subtitle' should be show up correctly
  When press push button 'Cancel'
  Then the dialog 'Subtitle' closed correctly
  And manual importance
