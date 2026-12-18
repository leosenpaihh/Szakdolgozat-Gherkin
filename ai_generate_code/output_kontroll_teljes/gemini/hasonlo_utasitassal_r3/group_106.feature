# Csoport: 106
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
# Teszt: AOOTest-724_Chart_ContextMenu_ChartFloor.html
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-723_Chart_ContextMenu_ChartArea.html

Feature: Chart Context Menu Functionality

Background:
Given a new spreadsheet document is created
And data is input and a chart is created
And all chart elements such as title, grid, and data series are enabled

Scenario Outline: Verify context menu options for various chart elements
When the user selects the "<element>"
And the user right clicks the mouse
Then the context menu should display for the "<element>"
And the user performs "<action>"
Then the "<result>" should be applied or displayed

Examples:
| element | action | result |
| Legend | Select Format Legend | Legend dialog is pop up |
| Legend | Select Position and Size | Position and Size dialog pops up |
| Chart Wall | Select Format Wall | Chart Wall dialog is pop up |
| Chart Wall | Select Position and Size | Position and Size dialog pops up |
| Chart Wall | Select Create/Delete Axes | Axes dialog is pop up |
| Chart Wall | Select Chart Type | Chart Type dialog is pop up |
| Chart Floor | Select 3D View | 3D View dialog is pop up |
| Axis | Select Format Axis | Axis dialog is pop up |
| Axis | Select Create Major Grid | Grid created correctly |
| Axis | Select Format Major Grid | Major Grid dialog is pop up |
| Axis | Select Create Axis Title | Axis title created correctly |
| Axis | Select Create Minor Grid | Minor Grid created correctly |
| Chart Area | Select Format Chart Area | Chart Area dialog is pop up |
| Chart Area | Select Insert Titles | Insert title dialog is pop up |
| Chart Area | Select Chart Type | Chart Type dialog is pop up |

Scenario: Verify context menu for drawing objects in chart area
Given the user inserts a drawing object in the chart area with text
When the user selects the drawing object and right clicks the mouse
Then a context menu should display
When the user selects Description
And inputs data and clicks OK
Then the description should be added correctly
When the user selects Name
And inputs data and clicks OK
Then the name should be added correctly
