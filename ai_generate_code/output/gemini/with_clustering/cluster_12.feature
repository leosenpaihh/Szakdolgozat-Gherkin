# Cluster: 12
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Chart Context Menu Functionality

Background:
Given a new spreadsheet document
And data is input
And a chart is created with all elements enabled

Scenario: Context menu operations on chart data points
Given the chart is not 3D
When I select a data point
And I right click the mouse
Then the context menu appears
When I select Format Data Point
Then the Data Point dialog appears
When I apply settings and click ok
Then the settings are applied correctly
When I select Create Single Data Label
Then a data label is created for the data point
When I right click the selected data point
And I select Format Single Data Label
Then the format dialog appears
When I apply changes and click ok
Then the settings are applied correctly
When I right click the selected data point
And I select Delete Single Data Label
Then the data label is deleted
When I right click the selected data point
And I select Reset Data Point
Then the data point is reset

Scenario: Context menu operations on data series
When I select a data series
And I right click the mouse
Then the context menu appears
When I select Format Data Series
Then the Data Series dialog appears
When I apply settings and click ok
Then the settings are applied correctly
When I select a data series in the Legend area
And I right click the mouse
Then the context menu appears
When I select Format Data Series
Then the Data Series dialog appears
When I apply settings and click ok
Then the settings are applied correctly
When I select a data series
And I select Create Data Labels
Then a data label is created for the data series
When I right click the selected data series
Then the context menu appears including Delete Data Labels