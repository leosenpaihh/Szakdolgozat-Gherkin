# Cluster: 106
# AI: DEEPSEEK
# Tesztesetek száma: 6

# Source: AOOTest-733_Chart_ContextMenu_Legend.html
Feature: Chart Context Menu Legend

  Scenario: Test context menu can work well when select Legend
    Given a new sc document is created and some data is entered and a chart is created
    And chart title, grid, data series and other chart elements are added
    When the Legend is selected
    Then the chart area is selected correctly
    When the user right clicks with the mouse
    Then the context menu is displayed
    When Format Legend is selected
    Then the Legend dialog is displayed
    When some settings are made on the dialog and OK is clicked
    Then the settings are applied to the Legend correctly
    When the Legend is selected again and the user right clicks with the mouse
    And Position and Size is selected
    Then the Position and Size dialog is displayed
    When some changes are made on the dialog and OK is clicked
    Then the settings are applied correctly

# Source: AOOTest-725_Chart_ContextMenu_ChartWall.html
Feature: AOOTest-725_Chart_ContextMenu_ChartWall
  Scenario: Test context menu can work well when select chart wall
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Select chart wall
    Then Chart area is select correctly. Like below picture
    When Right click mouse
    Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
    When Select Format Wall
    Then Chart Wall dialog is pop up
    When Make some setting on Chart Wall dialog and click ok
    Then Setting applied to chart wall correctly.
    When Repeat step 3 and step 4
    And Select Position and Size 
    Then Pop up Position and Size dialog 
    When Make some change and click 
    Then Setting applied correctly
    When Repeat step 3 and step 4
    And Select Create/Delete Axes
    Then Pop up insert title dialog
    When Check on or Check Off some check box on the Axes dialog and click OK
    Then Setting is applied. 
    When Repeat setp3 and step 4
    And Select Chart Type
    Then Chart Type dialog pop up correctly
    When Change type and click Ok
    Then change correctly.
    And Manual
    And Importance:

# Source: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
Feature: Chart Context Menu Drawing Object

  Scenario: Test context menu can work well when select Drawing Object
    Given a new sc document is created
    And some data is input and a chart is created
    When chart title, grid, data series etc are added
    Then all chart elements should be enabled
    When a drawing object is inserted in the Chart area and some text is input in it
    Then the drawing object is inserted correctly
    When the inserted drawing object is selected and the mouse is right-clicked
    Then a context menu pops up
    When Description is selected
    Then a dialog pops up
    When some data is input and OK is clicked
    Then the Description is added correctly
    When the drawing object is selected and the mouse is right-clicked again
    And Name is selected
    Then the Object Name dialog pops up
    When data is input and OK is clicked
    Then the Name is added correctly

# Source: AOOTest-724_Chart_ContextMenu_ChartFloor.html
Feature: Chart Context Menu - Chart Floor

  Scenario: Test context menu can work well when select chart Floor
    Given a new sc document with some data and a 3D chart created
    And chart title, grid, data series etc. are added with all chart elements enabled
    When the chart floor is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu pops up
    When 3D View is selected
    Then the 3D View dialog pops up
    When some settings are made on the 3D View dialog and OK is clicked
    Then the settings are applied correctly

# Source: AOOTest-722_Chart_ContextMenu_Axis.html
Feature: Chart Context Menu Axis

  Scenario: Test context menu can work well when select Axis
    Given New a sc document, input some data and create a chart
    When Add chart title, grid, data series etc (All chart element should be enable)
    And Select X or Y axis
    Then X or Y Axis is select correctly
    When Right click mouse
    Then Pop up context menu (If chart is not 3D type, 3D view will not display)
    When Select Format Axis
    Then X Axis dialog is pop up
    When Make some changes and click OK
    Then Changes applied correctly
    When Repeat step 3 and 4
    And Select Create Major Grid
    Then Grid create correctly
    When Repeat step 3 and 4
    Then Pop up context menu
    When Select Format Major Grid
    Then Pop up dialog
    When Make some changes and click OK
    Then Changes applied correctly
    When Repeat step 3 and 4
    And Select Create Axis Title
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
    Then Setting applied correctly

# Source: AOOTest-723_Chart_ContextMenu_ChartArea.html
Feature: Chart Context Menu Chart Area

Scenario: Test context menu can work well when select chart area
  Given New a sc document, input some data and create a chart
  When Add chart title, grid, data series etc (All chart element should be enable)
  And Select chart area
  Then Chart area is select correctly. Like below picture
  When Right click mouse
  Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
  When Select Format Chart Area
  Then Chart Area dialog is pop up
  When Make some setting on Chart Area dialog and click ok
  Then Setting applied to chart area correctly.
  When Repeat step 3 and setp 4
  And Select Insert Titles
  Then Pop up insert title dialog
  When Input title and click OK
  Then Title is create successfully.
  When Repeat setp3 and step 4
  And Select Chart Type
  Then Chart Type dialog pop up correctly
  When Change type and click Ok
  Then change correctly.
  And Manual
  And Importance:

