# Csoport: 106
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
# Teszt: AOOTest-724_Chart_ContextMenu_ChartFloor.html
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-723_Chart_ContextMenu_ChartArea.html

Feature: Chart Context Menu Functionality

Background:
Given a new spreadsheet document with data and a chart
And chart elements such as title, grid, and data series are enabled

Scenario Outline: Test context menu when selecting chart element
Given the chart is of type "<chartType>"
And the "<element>" is selected
When the user right-clicks the mouse
Then the context menu is displayed
And the "<option>" option is available in the context menu
When the user selects "<option>"
Then the "<dialog>" dialog is displayed
When the user makes changes and clicks OK
Then the settings are applied correctly

Examples:
| element | option | dialog | chartType |
| Legend | Format Legend | Legend | 2D |
| Chart Wall | Format Wall | Chart Wall | 2D or 3D |
| Chart Floor | 3D View | 3D View | 3D |
| Axis | Format Axis | Axis | 2D or 3D |
| Chart Area | Format Chart Area | Chart Area | 2D or 3D |

Scenario: Test additional context menu options for Legend
Given the Legend is selected
When the user right-clicks and selects Position and Size
Then the Position and Size dialog is displayed
When the user makes changes and clicks OK
Then the settings are applied correctly

Scenario: Test drawing object context menu options
Given a drawing object with text is inserted in the chart area
And the drawing object is selected
When the user right-clicks the mouse
Then the context menu is displayed
When the user selects Description
Then the Description dialog is displayed
When the user inputs data and clicks OK
Then the description is added correctly
When the user right-clicks again and selects Name
Then the Object Name dialog is displayed
When the user inputs data and clicks OK
Then the name is added correctly

Scenario: Test additional context menu options for Chart Wall
Given the Chart Wall is selected
When the user right-clicks and selects Position and Size
Then the Position and Size dialog is displayed
When the user makes changes and clicks OK
Then the settings are applied correctly
When the user right-clicks and selects Create/Delete Axes
Then the Axes dialog is displayed
When the user checks or unchecks options and clicks OK
Then the settings are applied
When the user right-clicks and selects Chart Type
Then the Chart Type dialog is displayed
When the user changes type and clicks OK
Then the change is applied correctly

Scenario: Test additional context menu options for Axis
Given the Axis is selected
When the user right-clicks and selects Create Major Grid
Then the major grid is created
When the user right-clicks and selects Format Major Grid
Then the Format Major Grid dialog is displayed
When the user makes changes and clicks OK
Then the settings are applied correctly
When the user right-clicks and selects Create Axis Title
Then the axis title is created
When the user right-clicks again
Then Create Axis Title is removed from the context menu
When the user selects Create Minor Grid
Then the minor grid is created
When the user right-clicks and selects Format Minor Grid
Then the Format Minor Grid dialog is displayed
When the user makes changes and clicks OK
Then the settings are applied correctly

Scenario: Test additional context menu options for Chart Area
Given the Chart Area is selected
When the user right-clicks and selects Insert Titles
Then the Insert Titles dialog is displayed
When the user inputs a title and clicks OK
Then the title is created successfully
When the user right-clicks and selects Chart Type
Then the Chart Type dialog is displayed
When the user changes type and clicks OK
Then the change is applied correctly
