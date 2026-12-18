# Csoport: 106
# Feltetel: hasonlo_utasitassal_r2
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
And data is input and a chart is generated
And all chart elements are enabled

Scenario Outline: Verify context menu functionality for various chart elements
When the user selects the <element>
And the user right clicks the mouse
Then the context menu should display
When the user selects <action>
Then the <dialog> should appear
When the user applies settings and clicks OK
Then the settings should be applied correctly

Examples:
| element      | action             | dialog                  |
| Legend       | Format Legend      | Legend dialog           |
| chart wall   | Format Wall        | Chart Wall dialog       |
| X or Y axis  | Format Axis        | X Axis dialog           |
| chart area   | Format Chart Area  | Chart Area dialog       |

Scenario: Verify context menu functionality for chart floor
Given the user has created a 3D chart
When the user selects the chart floor
And the user right clicks the mouse
Then the context menu should display
When the user selects 3D View
Then the 3D View dialog should appear
When the user applies settings and clicks OK
Then the settings should be applied correctly

Scenario: Verify context menu functionality for drawing object
Given a drawing object is inserted in the chart area with text
When the user selects the inserted drawing object
And the user right clicks the mouse
Then the context menu should display
When the user selects Description
And inputs data and clicks OK
Then the description should be added correctly
When the user selects Name
And inputs data and clicks OK
Then the name should be added correctly

Scenario Outline: Verify advanced context menu options for chart elements
When the user selects the <element>
And the user right clicks the mouse
When the user selects <action>
Then the <dialog> should appear
And the settings should be applied correctly

Examples:
| element    | action               | dialog                    |
| Legend     | Position and Size    | Position and Size dialog  |
| chart wall | Position and Size    | Position and Size dialog  |
| chart wall | Create/Delete Axes   | Axes dialog               |
| chart wall | Chart Type           | Chart Type dialog         |
| chart area | Insert Titles        | Insert title dialog       |
| chart area | Chart Type           | Chart Type dialog         |

Scenario: Verify context menu functionality for Axis grid and titles
When the user selects X or Y axis
And the user right clicks the mouse
When the user selects Create Major Grid
Then the major grid should be created correctly
When the user selects Format Major Grid
Then the Format Major Grid dialog should appear
When the user selects Create Axis Title
Then the axis title should be created
And the Create Axis Title option should be removed from the context menu
When the user selects Create Minor Grid
Then the minor grid should be created
And the Format Minor Grid option should be added to the context menu
When the user selects Format Minor Grid
Then the Minor Grid dialog should appear
