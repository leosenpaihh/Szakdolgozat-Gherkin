# Csoport: 106
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
# Teszt: AOOTest-724_Chart_ContextMenu_ChartFloor.html
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-723_Chart_ContextMenu_ChartArea.html

Feature: Context Menu Functionality for Chart Elements

  Background: 
    Given a new sc document is created
    And data is inputted to create a chart
    And chart title, grid, and data series are added (All chart elements should be enabled)

  Scenario Outline: Test context menu for <element>
    Given <element> is selected
    When the mouse is right clicked
    Then the context menu pops up similar to the picture
    And <action> is selected
    Then <result> is applied correctly

  Examples: 
    | element               | action                                 | result                                      |
    | Legend                | Format Legend                          | Legend dialog is pop up                    |
    | Legend                | Position and Size                      | Position and Size dialog is pop up         |
    | Chart Wall            | Format Wall                            | Chart Wall dialog is pop up                |
    | Chart Wall            | Create/Delete Axes                    | Insert title dialog is pop up              |
    | Chart Wall            | Chart Type                             | Chart Type dialog pops up correctly         |
    | Drawing Object        | Description                            | Description is added correctly              |
    | Drawing Object        | Name                                   | Object Name dialog pops up                  |
    | Chart Floor           | 3D View                               | 3D View dialog is pop up                   |
    | Axis                  | Format Axis                           | X Axis dialog is pop up                    |
    | Axis                  | Create Major Grid                     | Grid created correctly                      |
    | Axis                  | Create Axis Title                     | Axis title created correctly                |
    | Axis                  | Create Minor Grid                     | Minor Grid is created                       |
    | Chart Area            | Format Chart Area                     | Chart Area dialog is pop up                |
    | Chart Area            | Insert Titles                         | Title is created successfully               |
    | Chart Area            | Chart Type                            | Chart Type dialog pops up correctly         |
