# Cluster: 126
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
Feature: Writer Chart Legend Position and Size AutoFit

Scenario: Change legend position and size using Position and Size dialog
  Given a new Text Document is created
  And a chart with any type is created in the new document
  When the legend inside the new created chart is selected
  Then the Legend could be selected
  When right click on the legend
  Then the item 'Position and Size...' inside the pop up context menu
  When choose the item 'Position and Size...' item
  Then the 'Position and Size' dialog created correctly
  When change the selected point in 'Base Point' to the bottom-left one
  And change value inside spin box 'Position Y' to '0' and leave focus from said spin box
  Then the value inside spin box 'Position Y' changed to 0.62
  When change value inside spin box 'Position X' to '0' and leave focus from said spin box
  Then the value inside spin box 'Position X' changed to 0.81
  When change the selected point in 'Base Point' to the middle-center one
  Then the value inside spin box 'Position Y' changed to 0.31
  When change value inside spin box 'Position Y' to '100' and leave focus from said spin box
  Then the value inside spin box 'Position Y' changed to 3.23
  When change value inside spin box 'Position X' to '100' and leave focus from said spin box
  Then the value inside spin box 'Position X' changed to 5.90
  When press the 'Cancel' push button
  Then the dialog closed correctly

# Source: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html
Feature: AOOTest-652 Writer Chart Wall Position and Size AutoFit

Scenario: Test chart wall position and size adjustments with auto fit
  Given New a Text Document
  And Create a chart with any type in the new created document
  When Select the Wall inside the new created chart
  Then The Wall could be selected
  When Right click on the Wall
  Then The item 'Position and Size...' inside the pop up context menu
  When Choose the item 'Position and Size...' item
  Then The 'Position and Size' dialog created correctly
  When Change the selected point in 'Base Point' in group 'Position' to the bottom-left one
  And Change value inside spin box 'Position Y' to '0' and leave focus from said spin box
  Then The value inside spin box 'Position Y' changed to 0.62
  When Change value inside spin box 'Position X' to '0' and leave focus from said spin box
  Then The value inside spin box 'Position X' changed to 0.81
  When Change the selected point in 'Base Point' in group 'Position' to the middle-center one
  Then The value inside spin box 'Position Y' changed to 0.31
  When Change value inside spin box 'Position Y' to '100' and leave focus from said spin box
  Then The value inside spin box 'Position Y' changed to 3.23
  When Change value inside spin box 'Position X' to '100' and leave focus from said spin box
  Then The value inside spin box 'Position X' changed to 5.90
  When Change the selected point in 'Base Point' in group 'Size' to the bottom-left one
  And Change value inside spin box 'Width' to '0' and leave focus from said spin box
  Then The value inside spin box 'Width' changed to 0.01
  When Change value inside spin box 'Height' to '0' and leave focus from said spin box
  Then The value inside spin box 'Width' changed to 0.02
  When Un-check the check box 'Keep ratio'
  And Change value inside spin box 'Width' to '100' and leave focus from said spin box
  Then The value inside spin box 'Width' changed to 5.71
  When Change value inside spin box 'Height' to '100' and leave focus from said spin box
  Then The value inside spin box 'Height' changed to 5.19
  When Press the 'Cancel' push button
  Then The dialog closed correctly

