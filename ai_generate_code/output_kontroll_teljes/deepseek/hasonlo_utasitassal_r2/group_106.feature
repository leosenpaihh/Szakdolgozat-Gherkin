# Csoport: 106
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
# Teszt: AOOTest-724_Chart_ContextMenu_ChartFloor.html
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-723_Chart_ContextMenu_ChartArea.html

Feature: Chart Context Menu Operations

  Background:
    Given a new spreadsheet document has been created with data and a chart

  Scenario Outline: Test context menu for <chartElement>
    Given all chart elements are enabled
    When the user selects the <chartElement>
    And right-clicks the mouse
    Then the context menu pops up correctly
    When the user selects <menuOption>
    Then the <dialogName> dialog is displayed
    And the user makes changes and clicks OK
    Then the settings are applied correctly

    Examples:
      | chartElement   | menuOption               | dialogName            |
      | Legend         | Format Legend            | Legend                |
      | Chart Wall     | Format Wall              | Chart Wall            |
      | Chart Area     | Format Chart Area        | Chart Area            |
      | Chart Floor    | 3D View                  | 3D View               |
      | Axis           | Format Axis              | X Axis                |
      | Drawing Object | Description              | Description           |

  Scenario: Position and Size dialog for Legend
    Given the Legend is selected
    When the user right-clicks and selects Position and Size
    Then the Position and Size dialog pops up
    When the user makes changes and clicks OK
    Then the settings are applied correctly

  Scenario: Position and Size dialog for Chart Wall
    Given the Chart Wall is selected
    When the user right-clicks and selects Position and Size
    Then the Position and Size dialog pops up
    When the user makes changes and clicks OK
    Then the settings are applied correctly

  Scenario: Name dialog for Drawing Object
    Given a drawing object has been inserted in the chart area with text
    When the user selects the drawing object and right-clicks
    And selects Name
    Then the Object Name dialog pops up
    When the user inputs data and clicks OK
    Then the name is added correctly

  Scenario: Create/Delete Axes dialog for Chart Wall
    Given the Chart Wall is selected
    When the user right-clicks and selects Create/Delete Axes
    Then the insert title dialog pops up
    When the user checks or unchecks checkboxes and clicks OK
    Then the settings are applied

  Scenario: Chart Type dialog for Chart Wall
    Given the Chart Wall is selected
    When the user right-clicks and selects Chart Type
    Then the Chart Type dialog pops up
    When the user changes the type and clicks OK
    Then the change is applied correctly

  Scenario: Create Major Grid for Axis
    Given the Axis is selected
    When the user right-clicks and selects Create Major Grid
    Then the grid is created correctly

  Scenario: Format Major Grid for Axis
    Given the Axis is selected
    When the user right-clicks and selects Format Major Grid
    Then the Format Major Grid dialog pops up
    When the user makes changes and clicks OK
    Then the changes are applied correctly

  Scenario: Create Axis Title for Axis
    Given the Axis is selected
    When the user right-clicks and selects Create Axis Title
    Then the axis title is created correctly
    And Create Axis Title is removed from the context menu

  Scenario: Create Minor Grid for Axis
    Given the Axis is selected
    When the user right-clicks and selects Create Minor Grid
    Then the minor grid is created
    And Format Minor Grid is added to the context menu

  Scenario: Format Minor Grid for Axis
    Given the Axis is selected
    When the user right-clicks and selects Format Minor Grid
    Then the Minor Grid dialog pops up
    When the user makes changes and clicks OK
    Then the settings are applied correctly

  Scenario: Insert Titles dialog for Chart Area
    Given the Chart Area is selected
    When the user right-clicks and selects Insert Titles
    Then the insert title dialog pops up
    When the user inputs a title and clicks OK
    Then the title is created successfully

  Scenario: Chart Type dialog for Chart Area
    Given the Chart Area is selected
    When the user right-clicks and selects Chart Type
    Then the Chart Type dialog pops up
    When the user changes the type and clicks OK
    Then the change is applied correctly
