# Cluster: 106
# AI: GEMINI
# Tesztesetek száma: 6

# Source: AOOTest-733_Chart_ContextMenu_Legend.html
Feature: Chart Context Menu Legend

  Scenario: Test context menu can work well when select Legend
    Given a new spreadsheet document with chart data
    And a chart is created with all elements enabled including title, grid, and data series
    When I select the Legend
    Then the chart area should be selected correctly
    When I right click the mouse
    Then a context menu should pop up
    When I select Format Legend
    Then the Legend dialog should pop up
    When I apply settings in the Legend dialog and click ok
    Then the settings should be applied to the Legend correctly
    When I select the Legend again
    And I right click the mouse
    And I select Position and Size
    Then the Position and Size dialog should pop up
    When I apply changes in the Position and Size dialog and click ok
    Then the settings should be applied correctly

# Source: AOOTest-725_Chart_ContextMenu_ChartWall.html
Feature: Chart Context Menu Functionality

  Background:
    Given a new spreadsheet document
    And I have entered data and created a chart
    And I have added chart elements including title, grid, and data series

  Scenario: Verify context menu options for chart wall
    Given I select the chart wall
    When I right click the mouse
    Then the context menu should display
    When I select Format Wall
    Then the Chart Wall dialog should pop up
    When I apply settings in the Chart Wall dialog and click OK
    Then the settings should be applied to the chart wall correctly
    When I select the chart wall
    And I right click the mouse
    And I select Position and Size
    Then the Position and Size dialog should pop up
    When I make changes and click OK
    Then the position and size settings should be applied correctly
    When I select the chart wall
    And I right click the mouse
    And I select Create/Delete Axes
    Then the insert title dialog should pop up
    When I modify the axes checkboxes and click OK
    Then the axes settings should be applied
    When I select the chart wall
    And I right click the mouse
    And I select Chart Type
    Then the Chart Type dialog should pop up
    When I change the chart type and click OK
    Then the chart type should be updated correctly

# Source: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
Feature: Chart Context Menu Drawing Object Functionality

  Scenario: Test context menu can work well when selecting a Drawing Object
    Given a new spreadsheet document is created
    And some data is input and a chart is created
    And the chart title, grid, and data series are enabled
    When a drawing object is inserted in the chart area and text is input
    And the drawing object is selected and right-clicked
    Then a context menu appears
    When "Description" is selected from the menu
    And data is input and "OK" is clicked
    Then the description is added correctly
    When the drawing object is right-clicked again
    And "Name" is selected from the menu
    And data is input and "OK" is clicked
    Then the object name is added correctly

# Source: AOOTest-724_Chart_ContextMenu_ChartFloor.html
Feature: Chart Context Menu

  Scenario: Test context menu can work well when select chart Floor
    Given a new spreadsheet document with input data
    And a 3D chart is created
    And all chart elements including title, grid, and data series are enabled
    When I select the chart floor
    Then the chart area is selected correctly
    When I right click the mouse
    Then a context menu is displayed
    And I select 3D View from the context menu
    Then the 3D View dialog is displayed
    When I apply settings in the 3D View dialog and click ok
    Then the settings are applied correctly

# Source: AOOTest-722_Chart_ContextMenu_Axis.html
Feature: Chart Context Menu Axis Operations

Background:
Given a new spreadsheet document
And input some data
And create a chart with title, grid, and data series

Scenario: Verify chart axis and grid context menu functionality
When I select the X or Y axis
Then the axis should be selected correctly
When I right-click on the selected axis
Then the context menu should pop up
When I select Format Axis
Then the Format Axis dialog should pop up
When I make changes and click OK
Then the changes should be applied correctly

When I select Create Major Grid
Then the major grid should be created
When I right-click on the axis
Then the context menu should pop up
When I select Format Major Grid
Then the Format Major Grid dialog should pop up
When I make changes and click OK
Then the changes should be applied correctly

When I select Create Axis Title
Then the axis title should be created
When I right-click on the axis
Then the Create Axis Title option should be removed from the context menu

When I select Create Minor Grid
Then the minor grid should be created
When I right-click on the axis
Then the Format Minor Grid option should be present in the context menu
When I select Format Minor Grid
Then the Minor Grid dialog should pop up
When I make changes and click OK
Then the settings should be applied correctly

# Source: AOOTest-723_Chart_ContextMenu_ChartArea.html
Feature: Chart Context Menu Functionality

  Background:
    Given a new spreadsheet document
    And input data to create a chart
    And all chart elements are enabled including chart title, grid, and data series

  Scenario: Test context menu can work well when selecting chart area
    Given the chart area is selected
    When I right click the mouse
    Then the context menu is displayed
    And I select Format Chart Area
    Then the Chart Area dialog is displayed
    When I apply settings in the Chart Area dialog and click OK
    Then the settings are applied to the chart area correctly
    When I select the chart area
    And I right click the mouse
    And I select Insert Titles
    Then the insert title dialog is displayed
    When I input a title and click OK
    Then the title is created successfully
    When I select the chart area
    And I right click the mouse
    And I select Chart Type
    Then the Chart Type dialog is displayed
    When I change the chart type and click OK
    Then the chart type is changed correctly

