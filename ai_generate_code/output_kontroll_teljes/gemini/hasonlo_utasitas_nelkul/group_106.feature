# Csoport: 106
# Feltetel: hasonlo_utasitas_nelkul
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
And some data is input and a chart is created
And the chart title, grid, and data series are enabled

Scenario: Test context menu can work well when select Legend
When I select the Legend
And I right click the mouse
Then a context menu should pop up
When I select Format Legend
Then the Legend dialog should pop up
And I apply settings in the dialog and click ok
Then the settings should be applied to the Legend correctly
When I select the Legend again
And I right click the mouse
When I select Position and Size
Then the Position and Size dialog should pop up
And I apply settings in the dialog and click ok
Then the settings should be applied correctly

Scenario: Test context menu can work well when select chart wall
When I select the chart wall
And I right click the mouse
Then a context menu should pop up
When I select Format Wall
Then the Chart Wall dialog should pop up
And I apply settings on the Chart Wall dialog and click ok
Then the settings should be applied to the chart wall correctly
When I select the chart wall
And I right click the mouse
When I select Position and Size
Then the Position and Size dialog should pop up
And I apply settings and click ok
Then the settings should be applied correctly
When I select the chart wall
And I right click the mouse
When I select Create/Delete Axes
Then the insert title dialog should pop up
And I modify the check boxes on the Axes dialog and click OK
Then the settings should be applied
When I select the chart wall
And I right click the mouse
When I select Chart Type
Then the Chart Type dialog should pop up
And I change the type and click Ok
Then the changes should be applied correctly

Scenario: Test context menu can work well when select Drawing Object
When I insert a drawing object in the chart area
And I input text in the drawing object
Then the object should be inserted correctly
When I select the drawing object and right click the mouse
Then a context menu should pop up
When I select Description
Then the Description dialog should pop up
And I input data and click OK
Then the description should be added correctly
When I select the drawing object and right click the mouse
When I select Name
Then the Object Name dialog should pop up
And I input data and click OK
Then the name should be added correctly

Scenario: Test context menu can work well when select chart Floor
Given a new spreadsheet document is created
And some data is input and a 3D chart is created
And the chart title, grid, and data series are enabled
When I select the chart floor
And I right click the mouse
Then a context menu should pop up
When I select 3D View
Then the 3D View dialog should pop up
And I apply settings on the 3D View dialog and click ok
Then the settings should be applied correctly

Scenario: Test context menu can work well when select Axis
When I select X or Y axis
And I right click the mouse
Then a context menu should pop up
When I select Format Axis
Then the Axis dialog should pop up
And I make changes and click OK
Then the changes should be applied correctly
When I select the axis and right click the mouse
When I select Create Major Grid
Then the grid should be created correctly
When I select the axis and right click the mouse
When I select Format Major Grid
Then the Format Major Grid dialog should pop up
And I make changes and click OK
Then the changes should be applied correctly
When I select the axis and right click the mouse
When I select Create Axis Title
Then the axis title should be created correctly
When I select the axis and right click the mouse
Then the Create Axis Title option should be removed from the context menu
When I select the axis and right click the mouse
When I select Create Minor Grid
Then the Minor Grid should be created
When I select the axis and right click the mouse
Then Format Minor Grid should be visible in the context menu
When I select Format Minor Grid
Then the Minor Grid dialog should pop up
And I make changes and click Ok
Then the settings should be applied correctly

Scenario: Test context menu can work well when select chart area
When I select the chart area
And I right click the mouse
Then a context menu should pop up
When I select Format Chart Area
Then the Chart Area dialog should pop up
And I apply settings on the Chart Area dialog and click ok
Then the settings should be applied to the chart area correctly
When I select the chart area
And I right click the mouse
When I select Insert Titles
Then the insert title dialog should pop up
And I input a title and click OK
Then the title should be created successfully
When I select the chart area
And I right click the mouse
When I select Chart Type
Then the Chart Type dialog should pop up
And I change the type and click Ok
Then the changes should be applied correctly
