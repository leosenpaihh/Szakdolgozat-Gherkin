# Cluster: 90
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-300_Chart_Refresh_SC.html
Feature: Chart Refresh Functionality

  Scenario: Verify chart responsiveness to data and format changes
    Given I launch the application and create a SC document
    And I input data into several columns and rows
    And I select the sample data and create a chart
    When I modify the data source
    Then the chart is refreshed correctly
    When I modify the data range
    Then the chart is refreshed correctly
    And I double click the chart to enter edit mode
    And I select a chart type from the context menu
    And I change the chart type to a different chart of the same category
    Then the chart changes correctly
    When I press undo
    Then the action is undone correctly
    When I press redo
    Then the action is redone correctly
    And I select a different chart category and repeat the chart modification steps
    Then the result is correct

# Source: AOOTest-635_Chart_Refresh.html
Feature: Chart Refresh and Modification in Text Document

Scenario: Verify chart creation, modification, undo, and redo operations
Given a new Text Document is open
When I navigate to the main menu and select Insert, Object, and Chart
And I select a chart type and click ok
Then a chart should be created correctly

When I double click the chart and select chart data from the context menu
Then the chart data dialog should pop up

When I modify the data by inserting or deleting a row and click Ok
Then the chart should be refreshed correctly

When I press undo
Then the last action should be undone correctly
When I press redo
Then the action should be redone correctly

When I double click the chart to enter edit mode
And I select a different chart type from the context menu
Then the chart type should change correctly

When I press undo
Then the chart type change should be undone correctly
When I press redo
Then the chart type change should be redone correctly

When I repeat the modification steps with a different chart category
Then the result should be correct

