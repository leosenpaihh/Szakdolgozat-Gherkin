# Csoport: 90
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Chart Refresh Functionality

Background:
Given the user has an application open with an active document

Scenario Outline: Modify chart data and appearance
Given the user has created a chart in a document with sample data
When the user modifies the "<modification_type>"
Then the chart is refreshed correctly

Examples:
| modification_type |
| data source |
| data range |
| insert or delete rows in chart data |

Scenario: Perform chart operations
Given a chart exists in the document
When the user double clicks the chart to enter edit mode
And the user selects a new "<chart_category>" and "<chart_type>" from the context menu
Then the chart changes correctly
And the user performs an undo operation
Then the undo is performed correctly
And the user performs a redo operation
Then the redo is performed correctly

Examples:
| chart_category | chart_type |
| same category | different type |
| different category | different type |
