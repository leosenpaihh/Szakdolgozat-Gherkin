# Csoport: 106
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
# Teszt: AOOTest-724_Chart_ContextMenu_ChartFloor.html
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-723_Chart_ContextMenu_ChartArea.html

Feature: Chart Context Menu Tests

  Scenario: Test context menu can work well when select Legend
    Given a new sc document with data and a chart
    And chart title, grid, and data series are added
    When the Legend is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu is displayed
    When Format Legend is selected
    Then the Legend dialog is displayed
    When settings are made on the dialog and OK is clicked
    Then the settings are applied to the Legend correctly
    When the Legend is selected and right-clicked again
    And Position and Size is selected
    Then the Position and Size dialog is displayed
    When changes are made and OK is clicked
    Then the settings are applied correctly

  Scenario: Test context menu can work well when select chart wall
    Given a new sc document with data and a chart
    And chart title, grid, and data series are added
    When the chart wall is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu is displayed
    When Format Wall is selected
    Then the Chart Wall dialog is displayed
    When settings are made on the Chart Wall dialog and OK is clicked
    Then the settings are applied to the chart wall correctly
    When the chart wall is selected and right-clicked again
    And Position and Size is selected
    Then the Position and Size dialog is displayed
    When changes are made and OK is clicked
    Then the settings are applied correctly
    When the chart wall is selected and right-clicked again
    And Create/Delete Axes is selected
    Then the insert title dialog is displayed
    When check boxes are toggled on the Axes dialog and OK is clicked
    Then the setting is applied
    When the chart wall is selected and right-clicked again
    And Chart Type is selected
    Then the Chart Type dialog is displayed correctly
    When the type is changed and OK is clicked
    Then the change is applied correctly

  Scenario: Test context menu can work well when select Drawing Object
    Given a new sc document with data and a chart
    And chart title, grid, and data series are added
    When a drawing object is inserted in the chart area with text
    Then the drawing object is inserted correctly
    When the inserted drawing object is selected and right-clicked
    Then the context menu is displayed
    When Description is selected
    Then the Description dialog is displayed
    When data is entered and OK is clicked
    Then the description is added correctly
    When the drawing object is right-clicked again and Name is selected
    Then the Object Name dialog is displayed
    When data is entered and OK is clicked
    Then the name is added correctly

  Scenario: Test context menu can work well when select chart Floor
    Given a new sc document with data and a 3D chart
    And chart title, grid, and data series are added
    When the chart floor is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu is displayed
    When 3D View is selected
    Then the 3D View dialog is displayed
    When settings are made on the 3D View dialog and OK is clicked
    Then the settings are applied correctly

  Scenario: Test context menu can work well when select Axis
    Given a new sc document with data and a chart
    And chart title, grid, and data series are added
    When the X or Y axis is selected
    Then the X or Y axis is selected correctly
    When the mouse is right-clicked
    Then the context menu is displayed
    When Format Axis is selected
    Then the X Axis dialog is displayed
    When changes are made and OK is clicked
    Then the changes are applied correctly
    When the axis is selected and right-clicked again
    And Create Major Grid is selected
    Then the grid is created correctly
    When the axis is selected and right-clicked again
    And Format Major Grid is selected
    Then the Format Major Grid dialog is displayed
    When changes are made and OK is clicked
    Then the changes are applied correctly
    When the axis is selected and right-clicked again
    And Create Axis Title is selected
    Then the axis title is created correctly
    When the axis is selected and right-clicked again
    Then Create Axis Title is removed from the context menu
    When Create Minor Grid is selected
    Then the minor grid is created
    When the axis is selected and right-clicked again
    Then Format Minor Grid is added to the context menu
    When Format Minor Grid is selected
    Then the Minor Grid dialog is displayed
    When changes are made and OK is clicked
    Then the settings are applied correctly

  Scenario: Test context menu can work well when select chart area
    Given a new sc document with data and a chart
    And chart title, grid, and data series are added
    When the chart area is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu is displayed
    When Format Chart Area is selected
    Then the Chart Area dialog is displayed
    When settings are made on the Chart Area dialog and OK is clicked
    Then the settings are applied to the chart area correctly
    When the chart area is selected and right-clicked again
    And Insert Titles is selected
    Then the insert title dialog is displayed
    When a title is entered and OK is clicked
    Then the title is created successfully
    When the chart area is selected and right-clicked again
    And Chart Type is selected
    Then the Chart Type dialog is displayed correctly
    When the type is changed and OK is clicked
    Then the change is applied correctly
