# Csoport: 106
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
# Teszt: AOOTest-724_Chart_ContextMenu_ChartFloor.html
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-723_Chart_ContextMenu_ChartArea.html

Feature: Chart Context Menu Functionality

  Background: 
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)

  Scenario: Test context menu can work well when select Legend
    Given Select Legend 
    Then Chart area is select correctly. 
    When Right click mouse
    Then Pop up context menu 
    When Select Format Legend 
    Then Legend dialog is pop up
    When Make some setting on this dialog and click ok
    Then Setting applied to Legend correctly.
    When Repeat step 3 and step 4
    
    When Select Position and Size 
    Then Pop up Position and Size dialog
    When Make some changes on this dialog and click ok
    Then Setting applied correctly

  Scenario: Test context menu can work well when select chart wall
    Given Select chart wall
    Then Chart area is select correctly. 
    When Right click mouse
    Then Pop up context menu 
    When Select Format Wall
    Then Chart Wall dialog is pop up
    When Make some setting on Chart Wall dialog and click ok
    Then Setting applied to chart wall correctly.
    When Repeat step 3 and step 4
    
    When Select Position and Size 
    Then Pop up Position and Size dialog 
    When Make some change and click 
    Then Setting applied correctly
    
    When Select Create/Delete Axes
    Then Pop up insert title dialog
    When Check on or Check Off some check box on the Axes dialog and click OK
    Then Setting is applied. 
    
    When Select Chart Type
    Then Chart Type dialog pop up correctly
    When Change type and click Ok
    Then change correctly.

  Scenario: Test context menu can work well when select Drawing Object
    Given Insert a drawing object in Chart area and input some text in it 
    Then Insert correctly
    Given Select the inserted drawing object and right click Mouse
    Then Pop Up context menu 
    When Select Description 
    Then Pop up 
    When Input some data and click OK
    Then Description is added correctly
    When Repeat step 4 and select Name
    Then Object Name dialog pop up 
    When Input data and click OK
    Then Name added correctly

  Scenario: Test context menu can work well when select chart Floor
    Given Select chart floor
    Then Chart area is select correctly. 
    When Right click mouse
    Then Pop up context menu 
    When Select 3D View
    Then 3D View dialog is pop up
    When Make some setting on 3D View dialog and click ok
    Then Setting applied correctly.

  Scenario: Test context menu can work well when select Axis
    Given Select X or Y axis 
    Then X or Y Axis is select correctly. 
    When Right click mouse
    Then Pop up context menu 
    When Select Format Axis
    Then X Axis dialog is pop up
    When Make some changes and click OK
    Then Changes applied correctly
    When Repeat step 3 and 4
    
    When Select Create Major Grid
    Then Grid create correctly
    When Repeat step 3 and 4
    Then Pop up context menu 
    When Select Format Major Grid
    Then Pop up dialog 
    When Make some changes and click OK
    Then Changes applied correctly
    
    When Select Create Axis Title
    Then Axis title created correctly
    When Repeat step 3 and 4
    Then Check context menu, Create Axis Title is remove from context menu
    
    When Select Create Minor Grid
    Then Minor Grid is created
    When Repeat step 3 and 4
    Then Check there is Format Minor Grid is added into context menu
    When Select Format Minor Grid
    Then Pop up Minor Grid dialog
    When Make some changes and click Ok
    Then Setting applied correctly.

  Scenario: Test context menu can work well when select chart area
    Given Select chart area
    Then Chart area is select correctly. 
    When Right click mouse
    Then Pop up context menu 
    When Select Format Chart Area
    Then Chart Area dialog is pop up
    When Make some setting on Chart Area dialog and click ok
    Then Setting applied to chart area correctly.
    When Repeat step 3 and step 4
    
    When Select Insert Titles 
    Then Pop up insert title dialog
    When Input title and click OK
    Then Title is create successfully.
    
    When Repeat step 3 and step 4
    When Select Chart Type
    Then Chart Type dialog pop up correctly
    When Change type and click Ok
    Then change correctly.
