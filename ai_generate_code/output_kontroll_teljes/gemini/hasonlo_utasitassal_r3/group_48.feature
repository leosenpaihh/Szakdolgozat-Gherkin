# Csoport: 48
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Chart Context Menu Drawing Object Operations

Background:
Given a new spreadsheet document is created
And data is input and a chart is created
And all chart elements including title, grid, and data series are enabled

Scenario Outline: Modify drawing object properties via context menu
Given a drawing object is inserted into the chart area
When the user right-clicks on the drawing object
And the user selects the <menu_item>
And the user modifies the settings and clicks OK
Then the changes are applied to the drawing object correctly

Examples:
| menu_item |
| Line |
| Area |
| Text Object Properties |
| Position and Size |

Scenario: Copy drawing object from draw document to chart
Given a new drawing document with an inserted drawing object
When the user copies the object and pastes it into the chart in edit mode
Then the object is pasted into the chart correctly
