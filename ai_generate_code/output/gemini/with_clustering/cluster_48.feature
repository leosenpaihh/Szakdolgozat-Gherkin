# Cluster: 48
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Chart Context Menu Drawing Object Operations

Background:
Given a new spreadsheet document is created
And some data is input
And a chart is created with title, grid, and data series enabled

Scenario Outline: Verify context menu functionality for drawing objects in charts
Given a drawing object is inserted in the chart area
When the user selects the drawing object and right-clicks
And the user selects the "<option>" from the context menu
Then the "<dialog>" should be displayed
When the user makes changes and clicks OK
Then the changes should be applied correctly

Examples:
| option | dialog |
| Line | Line dialog |
| Area | Area dialog |

Scenario: Verify additional context menu properties for drawing objects
Given a drawing object from a drawing document is copied into the chart in edit mode
When the user selects the inserted drawing object and right-clicks
And the user selects "Text Object Properties"
Then the text object properties dialog should be displayed
When the user makes changes and clicks OK
Then the changes should be applied correctly
When the user selects the inserted drawing object and right-clicks
And the user selects "Position and Size"
Then the position and size dialog should be displayed
When the user makes changes and clicks OK
Then the changes should be applied correctly