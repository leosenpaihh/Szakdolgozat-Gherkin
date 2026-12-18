# Csoport: 60
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html

Feature: Writer 2D Chart Chart Wall Area Tab Via Context Menu

Scenario: AOOTest-637 Writer 2D Chart Chart Wall Area Tab Via Context Menu OK
  Given a new Text Document is created
  When the user goes to the main menu and selects Insert - Object - Chart and creates a 2D chart
  And the user double clicks on the chart to trigger the Chart Wall dialogue
  Then the Chart Wall dialogue should pop out
  When the user selects a color item from the drop down combo box for Fill, selects any color from the color panel, and clicks the OK button
  Then the selected color will apply to fill the background of the chart
  When the user clicks undo/redo from the edit menu
  Then the undo and redo works correctly
  When the user opens the chart wall dialogue again and selects any color
  Then the color will change according to the selection
  When the user selects Gradient from the drop down combo box
  Then the available options will be listed and checkbox for Automatic is checked
  When the user clicks undo/redo from the edit menu
  Then the undo and redo works correctly
  When the user opens the chart wall dialogue again and selects any gradient
  Then the selected gradient will be refreshed
  When the user selects Hatching from the Fill Combo box and selects anyone from the list
  Then the selected hatching will refresh in the bottom in the right way
  When the user clicks undo/redo from the edit menu
  Then the undo and redo works correctly
  When the user opens the chart wall dialogue again and selects any hatching and changes its background color
  Then changes will be refreshed correctly
  When the user selects Bitmap from the Fill drop down combo box and selects any bitmap from the list
  Then the selected bitmap will be refreshed
  When the user clicks undo/redo from the edit menu
  Then the undo and redo works correctly
  When the user reopens the chart wall dialogue and changes the properties of the bitmap and hits the reset button
  Then the bitmap will be stored to the initial one

Scenario: AOOTest-636 Writer 2D Chart Chart Wall Area Tab Via Context Menu Cancel
  Given a new Text Document is created
  When the user goes to the main menu and selects Insert - Object - Chart and creates a 2D chart
  And the user double clicks on the chart to trigger the Chart Wall dialogue
  Then the Chart Wall dialogue should pop out
  When the user selects a color item from the drop down combo box for Fill, selects any color from the color panel, and clicks the Cancel button
  Then the selected color will NOT apply to the background of the chart
  When the user clicks undo/redo from the edit menu
  Then the undo and redo works correctly
  When the user opens the chart wall dialogue again and selects any color
  Then the color will change according to the selection
  When the user selects Gradient from the drop down combo box
  Then the available options will be listed and checkbox for Automatic is checked
  When the user clicks undo/redo from the edit menu
  Then the undo and redo works correctly
  When the user opens the chart wall dialogue again and selects any gradient
  Then the selected gradient will be refreshed
  When the user selects Hatching from the Fill Combo box and selects anyone from the list
  Then the selected hatching will refresh in the bottom in the right way
  When the user clicks undo/redo from the edit menu
  Then the undo and redo works correctly
  When the user opens the chart wall dialogue again and selects any hatching and changes its background color
  Then changes will be refreshed correctly
  When the user selects Bitmap from the Fill drop down combo box and selects any bitmap from the list
  Then the selected bitmap will be refreshed
  When the user clicks undo/redo from the edit menu
  Then the undo and redo works correctly
  When the user reopens the chart wall dialogue and changes the properties of the bitmap and hits the reset button
  Then the bitmap will be stored to the initial one
