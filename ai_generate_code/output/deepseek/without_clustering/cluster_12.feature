# Cluster: 12
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-727_Chart_ContextMenu_DataPoint.html
Feature: Chart Context Menu Data Point

Scenario: Test context menu can work well when select chart data point
Given a new sc document is created and some data is input and a chart is created
And chart title, grid, data series etc are added with all chart elements enabled
When the chart data point is selected
Then the chart point is selected correctly
When the mouse is right clicked
Then the context menu pops up correctly and 3D view does not display if the chart is not 3D type
When Format Data Point is selected
Then the Data Point dialog pops up
When some settings are made on the Data Point dialog and OK is clicked
Then the settings are applied to the selected column correctly
When the data point is selected again and the mouse is right clicked
Then the context menu pops up with the expected options
When Format Single Data Label is selected
Then the corresponding dialog pops up
When some changes are made and OK is clicked
Then the settings are applied correctly
When Delete Single Data Label is selected
Then the data label is deleted correctly
When Reset Data Point is selected
Then the data point is reset correctly

# Source: AOOTest-728_Chart_ContextMenu_DataSeries.html
Feature: Chart Context Menu Data Series

Scenario: Test context menu can work well when select Data Series
  Given New a sc document, input some data and create a chart
  And Add chart title, grid, data series etc (All chart element should be enable)
  When Select data series
  Then Chart area is select correctly. Like below picture
  When Right click mouse
  Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
  When Select Format Data Series
  Then Data Series dialog is pop up
  When Make some setting on this dialog and click ok
  Then Setting applied to select Data Series correctly.
  When Select one data series in Legend area
  Then Select as below picture
  When Right click mouse
  Then Pop up below context menu
  When Select Format Data Series
  Then Pop up Data Series dialog
  When Make some setting on this dialog
  Then Setting applied correctly
  When Repeat step 3 and Step 4
  And Select Create Data Labels
  Then Data label is create for the selected data series
  When Select the data series which selected in step11 again and right click mouse
  Then Pop up menu like below. There is Delete Data labels is added.
  And Manual
  Then Importance:

