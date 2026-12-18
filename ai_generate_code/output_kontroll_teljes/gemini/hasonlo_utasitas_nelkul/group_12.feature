# Csoport: 12
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu Functionality

Background:
Given a new spreadsheet document
And input data and create a chart
And add chart title, grid, and data series with all chart elements enabled

Scenario: Test context menu can work well when select chart data point
When I select a chart data point
Then the chart point should be selected correctly
When I right click the mouse
Then a context menu should pop up
When I select Format Data Point
Then the Data Point dialog should pop up
When I make settings on the Data Point dialog and click ok
Then the settings should be applied to the selected column correctly
When I select the data point and right click
And I select Create Single Data Label
Then a data label should be created for the selected data point
When I select the data point and right click
And I select Format Single Data Label
Then the Format Single Data Label dialog should pop up
When I make changes and click ok
Then the settings should be applied correctly
When I select the data point and right click
And I select Delete Single Data Label
Then the data label should be deleted correctly
When I select the data point and right click
And I select Reset Data Point
Then the data point should be reset correctly

Scenario: Test context menu can work well when select Data Series
When I select a data series
Then the chart area should be selected correctly
When I right click the mouse
Then a context menu should pop up
When I select Format Data Series
Then the Data Series dialog should pop up
When I make settings on this dialog and click ok
Then the settings should be applied to the selected data series correctly
When I select one data series in the legend area
And I right click the mouse
Then a context menu should pop up
When I select Format Data Series
Then the Data Series dialog should pop up
When I make settings on this dialog and click ok
Then the settings should be applied correctly
When I select the data series and right click
And I select Create Data Labels
Then a data label should be created for the selected data series
When I select the same data series and right click
Then a context menu should pop up with Delete Data Labels available
