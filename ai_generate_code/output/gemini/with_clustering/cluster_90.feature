# Cluster: 90
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Chart Refresh Functionality

Background:
Given the user has an application open with a document supporting charts

Scenario: Refresh chart data and type modifications
Given a chart is created in the document
When the user modifies the data source or range
Then the chart should be refreshed correctly
When the user performs an undo operation
Then the undo should be applied correctly
When the user performs a redo operation
Then the redo should be applied correctly
When the user enters chart edit mode
And selects a new chart type from the context menu
Then the chart type should change correctly

Scenario Outline: Modify chart types across categories
Given a chart exists in the document
When the user modifies the chart using <action>
Then the result should be correct

Examples:
| action |
| change to different chart in same category |
| change to different chart in different category |