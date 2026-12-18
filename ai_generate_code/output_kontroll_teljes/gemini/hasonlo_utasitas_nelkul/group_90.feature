# Csoport: 90
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Chart Refresh Functionality

Scenario: Verify chart refresh in Spreadsheet document
Given I launch the application and create a spreadsheet document
And I input data in several columns and rows
And I select the data and create a chart
When I modify the data source
Then the chart refreshes correctly
When I modify the data range
Then the chart refreshes correctly
And I double click the chart to enter edit mode
And I select a new chart type from the context menu
Then the chart changes correctly
When I press undo
Then the action is undone correctly
When I press redo
Then the action is redone correctly
When I change to a different chart category and modify settings
Then the result is correct

Scenario: Verify chart refresh in Text document
Given I create a chart in a text document via Insert Object Chart
And I select a chart type
Then the chart is created correctly
When I double click the chart and select chart data from the context menu
Then the chart data dialog appears
When I modify the data by inserting or deleting a row and click OK
Then the chart refreshes correctly
When I press undo
Then the action is undone correctly
When I press redo
Then the action is redone correctly
And I double click the chart to enter edit mode
And I select a new chart type from the context menu
Then the chart changes correctly
When I press undo
Then the action is undone correctly
When I press redo
Then the action is redone correctly
When I change to a different chart category and modify settings
Then the result is correct
