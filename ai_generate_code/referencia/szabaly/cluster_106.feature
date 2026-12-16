# Cluster: 106
# Referencia: szabalyalapu
# Tesztesetek száma: 6

Feature: Cluster 106

# Source: AOOTest-733_Chart_ContextMenu_Legend.html
    Scenario: AOOTest-733 Chart ContextMenu Legend
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select Legend
        When Right click mouse
        When Select Format Legend
        When Make some setting on this dialog and click ok
        When Repeat step 3 and step 4
        When Select Position and Size
        When Make some changes on this dialog and click ok
        Then Setting applied correctly

# Source: AOOTest-725_Chart_ContextMenu_ChartWall.html
    Scenario: AOOTest-725 Chart ContextMenu ChartWall
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select chart wall
        When Right click mouse
        When Select Format Wall
        When Make some setting on Chart Wall dialog and click ok
        When Repeat step 3 and step 4
        When Select Position and Size
        When Make some change and click
        When Repeat step 3 and step 4
        When Select Create/Delete Axes
        When Check on or Check Off some check box on the Axes dialog and click OK
        When Repeat setp3 and step 4
        When Select Chart Type
        When Change type and click Ok
        Then change correctly.

# Source: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
    Scenario: AOOTest-732 Chart ContextMenu Drawing Object 3
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Insert a drawing object in Chart area and input some text in it
        When Select the inserted drawing object and right click Mouse
        When Select Description
        When Input some data and click OK
        When Repeat step 4 and select Name
        When Input data and click OK
        Then Name added correctly

# Source: AOOTest-724_Chart_ContextMenu_ChartFloor.html
    Scenario: AOOTest-724 Chart ContextMenu ChartFloor
        Given New a sc document, input some data and create a 3D chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select chart floor
        When Right click mouse
        When Select 3D View
        When Make some setting on 3D View dialog and click ok
        Then Setting applied correctly.

# Source: AOOTest-722_Chart_ContextMenu_Axis.html
    Scenario: AOOTest-722 Chart ContextMenu Axis
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select X or Y axis
        When Right click mouse
        When Select Format Axis
        When Make some changes and click OK
        When Repeat step 3 and 4
        When Select Create Major Grid
        When Repeat step 3 and 4
        When Select Format Major Grid
        When Make some changes and click OK
        When Repeat step 3 and 4
        When Select Create Axis Title
        When Repeat step 3 and 4
        When Select Create Minor Grid
        When Repeat step3 and 4
        When Select Format Minor Grid
        When Make some changes and click Ok
        Then Setting applied correctly

# Source: AOOTest-723_Chart_ContextMenu_ChartArea.html
    Scenario: AOOTest-723 Chart ContextMenu ChartArea
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select chart area
        When Right click mouse
        When Select Format Chart Area
        When Make some setting on Chart Area dialog and click ok
        When Repeat step 3 and setp 4
        When Select Insert Titles
        When Input title and click OK
        When Repeat setp3 and step 4
        When Select Chart Type
        When Change type and click Ok
        Then change correctly.
