# Cluster: 106
# AI: DEEPSEEK
# Tesztesetek száma: 6

Feature: Chart Context Menu Tests

  Background:
    Given a new sc document is created
    And some data is input and a chart is created
    And chart title, grid, data series and all chart elements are enabled

  Scenario: Test context menu can work well when select Legend
    When the Legend is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu is popped up
    When Format Legend is selected
    Then the Legend dialog is popped up
    When some settings are made on the dialog and OK is clicked
    Then the settings are applied to the Legend correctly
    When the Legend is selected and the mouse is right-clicked again
    And Position and Size is selected
    Then the Position and Size dialog is popped up
    When some changes are made on the dialog and OK is clicked
    Then the settings are applied correctly

  Scenario: Test context menu can work well when select chart wall
    When the chart wall is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu is popped up
    When Format Wall is selected
    Then the Chart Wall dialog is popped up
    When some settings are made on the Chart Wall dialog and OK is clicked
    Then the settings are applied to the chart wall correctly
    When the chart wall is selected and the mouse is right-clicked again
    And Position and Size is selected
    Then the Position and Size dialog is popped up
    When some changes are made and OK is clicked
    Then the settings are applied correctly
    When the chart wall is selected and the mouse is right-clicked again
    And Create/Delete Axes is selected
    Then the insert title dialog is popped up
    When some checkboxes are checked or unchecked on the Axes dialog and OK is clicked
    Then the settings are applied
    When the chart wall is selected and the mouse is right-clicked again
    And Chart Type is selected
    Then the Chart Type dialog is popped up correctly
    When the type is changed and OK is clicked
    Then the type is changed correctly

  Scenario: Test context menu can work well when select Drawing Object
    Given a drawing object is inserted in the chart area with some text
    When the inserted drawing object is selected and the mouse is right-clicked
    Then the context menu is popped up
    When Description is selected
    Then the Description dialog is popped up
    When some data is input and OK is clicked
    Then the description is added correctly
    When the drawing object is selected and the mouse is right-clicked again
    And Name is selected
    Then the Object Name dialog is popped up
    When data is input and OK is clicked
    Then the name is added correctly

  Scenario: Test context menu can work well when select chart Floor
    Given a 3D chart is created
    When the chart floor is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu is popped up
    When 3D View is selected
    Then the 3D View dialog is popped up
    When some settings are made on the 3D View dialog and OK is clicked
    Then the settings are applied correctly

  Scenario: Test context menu can work well when select Axis
    When the X or Y axis is selected
    Then the X or Y axis is selected correctly
    When the mouse is right-clicked
    Then the context menu is popped up
    When Format Axis is selected
    Then the Axis dialog is popped up
    When some changes are made and OK is clicked
    Then the changes are applied correctly
    When the axis is selected and the mouse is right-clicked again
    And Create Major Grid is selected
    Then the grid is created correctly
    When the axis is selected and the mouse is right-clicked again
    And Format Major Grid is selected
    Then the Major Grid dialog is popped up
    When some changes are made and OK is clicked
    Then the changes are applied correctly
    When the axis is selected and the mouse is right-clicked again
    And Create Axis Title is selected
    Then the axis title is created correctly
    When the axis is selected and the mouse is right-clicked again
    Then Create Axis Title is removed from the context menu
    When Create Minor Grid is selected
    Then the minor grid is created
    When the axis is selected and the mouse is right-clicked again
    Then Format Minor Grid is added to the context menu
    When Format Minor Grid is selected
    Then the Minor Grid dialog is popped up
    When some changes are made and OK is clicked
    Then the settings are applied correctly

  Scenario: Test context menu can work well when select chart area
    When the chart area is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu is popped up
    When Format Chart Area is selected
    Then the Chart Area dialog is popped up
    When some settings are made on the Chart Area dialog and OK is clicked
    Then the settings are applied to the chart area correctly
    When the chart area is selected and the mouse is right-clicked again
    And Insert Titles is selected
    Then the insert title dialog is popped up
    When a title is input and OK is clicked
    Then the title is created successfully
    When the chart area is selected and the mouse is right-clicked again
    And Chart Type is selected
    Then the Chart Type dialog is popped up correctly
    When the type is changed and OK is clicked
    Then the type is changed correctly