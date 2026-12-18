# Cluster: 106
# AI: OPENAI
# Tesztesetek száma: 6

# Source: AOOTest-733_Chart_ContextMenu_Legend.html
Feature: Chart Context Menu Functionality

  Background:
    Given a new document is created
    And some data is input
    And a chart is created
    And chart title, grid, and data series are added

  Scenario: Test context menu can work well when selecting Legend
    Given the Legend is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then a context menu pops up
    And if the chart is not 3D type, the 3D view will not display
    When "Format Legend" is selected
    Then the Legend dialog pops up
    When some settings are made on this dialog and "OK" is clicked
    Then the settings are applied to the Legend correctly
    When step 3 and step 4 are repeated
    When "Position and Size" is selected
    Then the Position and Size dialog pops up
    When some changes are made on this dialog and "OK" is clicked
    Then the settings are applied correctly

# Source: AOOTest-725_Chart_ContextMenu_ChartWall.html
Feature: Chart Context Menu Functionality

  Background: 
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart elements should be enabled)

  Scenario: Test context menu can work well when selecting the chart wall
    Given Select chart wall
    Then Chart area is selected correctly
    When Right click mouse
    Then Pop up context menu displays
    When Select Format Wall
    Then Chart Wall dialog is popped up
    When Make some setting on Chart Wall dialog and click ok
    Then Setting is applied to chart wall correctly
    When Repeat step 3 and step 4
    When Select Position and Size
    Then Pop up Position and Size dialog
    When Make some change and click
    Then Setting applied correctly
    When Repeat step 3 and step 4
    When Select Create/Delete Axes
    Then Pop up insert title dialog
    When Check on or Check Off some check box on the Axes dialog and click OK
    Then Setting is applied 
    When Repeat step 3 and step 4
    When Select Chart Type
    Then Chart Type dialog pops up correctly
    When Change type and click Ok
    Then Change is applied correctly
    And Importance is noted

# Source: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
Feature: Context Menu for Drawing Object in Chart

  Background:
    Given a new sc document
    And input some data
    And create a chart
    And add chart title, grid, data series etc

  Scenario: Test context menu functionality for Drawing Object
    Given all chart elements are enabled
    When I insert a drawing object in the chart area and input some text in it
    Then the drawing object should be inserted correctly
    When I select the inserted drawing object and right click with the mouse
    Then a pop-up context menu should appear
    When I select "Description" from the context menu
    Then a dialog for inputting data should pop up
    When I input some data and click OK
    Then the description should be added correctly
    When I repeat the previous step and select "Name"
    Then the object name dialog should pop up
    When I input data and click OK
    Then the name should be added correctly

# Source: AOOTest-724_Chart_ContextMenu_ChartFloor.html
Feature: Context Menu Functionality for Chart Floor

  Background:
    Given a new document is created
    And some data is inputted
    And a 3D chart is created
    And chart elements like title, grid, and data series are enabled

  Scenario: Verify context menu functionality on selecting chart floor
    Given the chart floor is selected
    Then the chart area should be selected correctly
    When the right mouse button is clicked
    Then a context menu should pop up
    And if the chart is not of 3D type, the 3D view option will not display
    When the 3D view option is selected
    Then the 3D view dialog should pop up
    When some settings are made on the 3D view dialog and OK is clicked
    Then the settings should be applied correctly

# Source: AOOTest-722_Chart_ContextMenu_Axis.html
Feature: Test context menu functionality for Axis

  Background:
    Given a new document is created
    And some data is inputted to create a chart 
    And chart title, grid, and data series are added

  Scenario: Verify context menu operations on X or Y axis
    Given X or Y axis is selected
    When the mouse is right-clicked
    Then a context menu should pop up
    And if the chart is not 3D type, the 3D view option should not be displayed

    When "Format Axis" is selected
    Then the X Axis dialog should pop up

    When changes are made and OK is clicked
    Then the changes should be applied correctly

    When step 3 and 4 are repeated
    When "Create Major Grid" is selected
    Then the grid should be created correctly

    When step 3 and 4 are repeated
    When "Format Major Grid" is selected
    Then the pop-up dialog should be displayed

    When changes are made and OK is clicked
    Then the changes should be applied correctly

    When step 3 and 4 are repeated
    When "Create Axis Title" is selected
    Then the axis title should be created correctly

    When step 3 and 4 are repeated
    Then "Create Axis Title" should be removed from the context menu

    When "Create Minor Grid" is selected
    Then the minor grid should be created

    When step 3 and 4 are repeated
    Then "Format Minor Grid" should be added to the context menu

    When "Format Minor Grid" is selected
    Then the Minor Grid dialog should pop up

    When changes are made and OK is clicked
    Then the settings should be applied correctly

    When step 3 is repeated
    Then the importance should be noted

# Source: AOOTest-723_Chart_ContextMenu_ChartArea.html
Feature: Chart Context Menu Functionality

  Background: 
    Given a new document is created
    And some data is inputted
    And a chart is created

  Scenario: Test context menu can work well when selecting chart area
    When the chart title, grid, and data series are added
    And the chart area is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu pops up
    And if the chart is not a 3D type, the 3D view will not display
    When "Format Chart Area" is selected
    Then the Chart Area dialog pops up
    When some settings are made on the Chart Area dialog and OK is clicked
    Then the settings are applied to the chart area correctly
    When steps 3 and 4 are repeated
    And "Insert Titles" is selected
    Then the insert title dialog pops up
    When a title is inputted and OK is clicked
    Then the title is created successfully
    When steps 3 and 4 are repeated
    And "Chart Type" is selected
    Then the Chart Type dialog pops up correctly
    When the type is changed and OK is clicked
    Then the change is applied correctly

