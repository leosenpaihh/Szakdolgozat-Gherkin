# Cluster: 106
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 6

Feature: Cluster 106

# Source: AOOTest-733_Chart_ContextMenu_Legend.html
    Scenario: AOOTest-733 Chart ContextMenu Legend
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select Legend
        Then Chart area is select correctly. Like below picture
        When Right click mouse
        Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
        When Select Format Legend
        Then Legend dialog is pop up
        When Make some setting on this dialog and click ok
        Then Setting applied to Legend correctly.
        When Repeat step 3 and step 4
        When Select Position and Size
        Then Pop up Position and Size dialog
        When Make some changes on this dialog and click ok
        Then Setting applied correctly

# Source: AOOTest-725_Chart_ContextMenu_ChartWall.html
    Scenario: AOOTest-725 Chart ContextMenu ChartWall
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select chart wall
        Then Chart area is select correctly. Like below picture
        When Right click mouse
        Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
        When Select Format Wall
        Then Chart Wall dialog is pop up
        When Make some setting on Chart Wall dialog and click ok
        Then Setting applied to chart wall correctly.
        When Repeat step 3 and step 4
        When Select Position and Size
        Then Pop up Position and Size dialog
        When Make some change and click
        Then Setting applied correctly
        When Repeat step 3 and step 4
        When Select Create/Delete Axes
        Then Pop up insert title dialog
        When Check on or Check Off some check box on the Axes dialog and click OK
        Then Setting is applied.
        When Repeat setp3 and step 4
        When Select Chart Type
        Then Chart Type dialog pop up correctly
        When Change type and click Ok
        Then change correctly.

# Source: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
    Scenario: AOOTest-732 Chart ContextMenu Drawing Object 3
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Insert a drawing object in Chart area and input some text in it
        Then Insert correctly
        When Select the inserted drawing object and right click Mouse
        Then Pop Up context menu as below picture (The menu item description and Name may be need update)
        When Select Description
        Then Pop up
        When Input some data and click OK
        Then Description is added correctly
        When Repeat step 4 and select Name
        Then Object Name dialog pop up
        When Input data and click OK
        Then Name added correctly

# Source: AOOTest-724_Chart_ContextMenu_ChartFloor.html
    Scenario: AOOTest-724 Chart ContextMenu ChartFloor
        Given New a sc document, input some data and create a 3D chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select chart floor
        Then Chart area is select correctly. Like below picture
        When Right click mouse
        Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
        When Select 3D View
        Then 3D View dialog is pop up
        When Make some setting on 3D View dialog and click ok
        Then Setting applied correctly.

# Source: AOOTest-722_Chart_ContextMenu_Axis.html
    Scenario: AOOTest-722 Chart ContextMenu Axis
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select X or Y axis
        Then X or Y Axis is select correctly. Like below picture
        When Right click mouse
        Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
        When Select Format Axis
        Then X Axis dialog is pop up
        When Make some changes and click OK
        Then Changes applied correctly
        When Repeat step 3 and 4
        When Select Create Major Grid
        Then Grid create correctly
        When Repeat step 3 and 4
        Then Pop up context menu like below picture.
        When Select Format Major Grid
        Then Pop up dialog as below
        When Make some changes and click OK
        Then Changes applied correctly
        When Repeat step 3 and 4
        When Select Create Axis Title
        Then Axis title created correctly
        When Repeat step 3 and 4
        Then Check context menu, Create Axis Title is remove from context menu
        When Select Create Minor Grid
        Then Minor Grid is created
        When Repeat step3 and 4
        Then Check there is Format Minor Grid is added into context menu
        When Select Format Minor Grid
        Then Pop up Minor Grid dialog
        When Make some changes and click Ok
        Then Setting applied correctly

# Source: AOOTest-723_Chart_ContextMenu_ChartArea.html
    Scenario: AOOTest-723 Chart ContextMenu ChartArea
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select chart area
        Then Chart area is select correctly. Like below picture
        When Right click mouse
        Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
        When Select Format Chart Area
        Then Chart Area dialog is pop up
        When Make some setting on Chart Area dialog and click ok
        Then Setting applied to chart area correctly.
        When Repeat step 3 and setp 4
        When Select Insert Titles
        Then Pop up insert title dialog
        When Input title and click OK
        Then Title is create successfully.
        When Repeat setp3 and step 4
        When Select Chart Type
        Then Chart Type dialog pop up correctly
        When Change type and click Ok
        Then change correctly.
