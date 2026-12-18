# Csoport: 12
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu Functionality

Background:
Given a new spreadsheet document
And data is input and a chart is created
And all chart elements including title, grid, and data series are enabled

Scenario: Verify context menu functionality for chart data points
When I select a chart data point
And I right click the mouse
Then the context menu should display
When I select "Format Data Point"
Then the Data Point dialog should pop up
When I apply settings in the dialog and click ok
Then the settings should be applied to the selected column
When I select "Create Single Data Label"
Then a data label should be created for the selected data point
When I right click the previously selected data point
And I select "Format Single Data Label"
Then the Format Single Data Label dialog should pop up
When I make changes and click ok
Then the settings should be applied correctly
When I right click the previously selected data point
And I select "Delete Single Data Label"
Then the data label should be deleted
When I right click the previously selected data point
And I select "Reset Data Point"
Then the data point should be reset

Scenario: Verify context menu functionality for data series
When I select a data series
And I right click the mouse
Then the context menu should display
When I select "Format Data Series"
Then the Data Series dialog should pop up
When I apply settings in the dialog and click ok
Then the settings should be applied to the selected data series
When I select the data series in the Legend area
And I right click the mouse
Then the context menu should display
When I select "Format Data Series"
Then the Data Series dialog should pop up
When I apply settings in the dialog
Then the settings should be applied correctly
When I select the data series again
And I select "Create Data Labels"
Then a data label should be created for the selected data series
When I right click the data series
Then the context menu should contain "Delete Data labels"
