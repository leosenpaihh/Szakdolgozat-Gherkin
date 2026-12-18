# Csoport: 35
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-747_Adjust_chart_Chart_type_Stock.html

Feature: Chart Context Menu and Chart Type Adjustment

Scenario: Test context menu can work well when select chart wall
  Given a new sc document with some data and a chart
  And chart title, grid, data series, and all chart elements are enabled
  When the chart wall is selected
  Then the chart area is selected correctly
  When the mouse is right-clicked
  Then the context menu pops up
  When Format Wall is selected
  Then the Chart Wall dialog pops up
  When settings are made on the Chart Wall dialog and OK is clicked
  Then the settings are applied to the chart wall correctly
  When the chart wall is selected and the mouse is right-clicked again
  And Position and Size is selected
  Then the Position and Size dialog pops up
  When changes are made and OK is clicked
  Then the settings are applied correctly
  When the chart wall is selected and the mouse is right-clicked again
  And Create/Delete Axes is selected
  Then the insert title dialog pops up
  When check boxes on the Axes dialog are checked or unchecked and OK is clicked
  Then the setting is applied
  When the chart wall is selected and the mouse is right-clicked again
  And Chart Type is selected
  Then the Chart Type dialog pops up correctly
  When the type is changed and OK is clicked
  Then the change is applied correctly

Scenario: Adjust chart type to Stock
  Given a new sc document with data for Binders, Desk, PEN, Pen Sets, and Pencils
  And a range is selected and a chart is created
  And the chart is double-clicked to enter chart edit mode
  When Layout - Chart Type is clicked
  Then the Chart Type dialog pops up
  When Stock is checked in the left panel
  Then the Stock type is displayed in the right panel
  When one type is selected in the type list
  Then the chart changes to the selected stock type
  When OK is clicked
  And the document is saved, closed, and re-opened
  Then the chart setting is not lost
