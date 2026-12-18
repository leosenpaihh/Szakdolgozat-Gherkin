# Csoport: 106
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
# Teszt: AOOTest-724_Chart_ContextMenu_ChartFloor.html
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-723_Chart_ContextMenu_ChartArea.html

Feature: Chart Context Menu Functionality

  Background:
    Given a new spreadsheet document
    And data is inputted and a chart is created
    And all chart elements such as title, grid, and data series are enabled

  Scenario Outline: Test context menu functionality for different chart elements
    Given <chart_element> is selected
    When the mouse is right-clicked
    Then the context menu is displayed correctly
    And the <dialog_name> dialog is popped up
    When some settings are made and clicked OK
    Then settings are applied correctly
    And <additional_action> is performed
    And the <additional_dialog> dialog is displayed correctly
    When some changes are made and clicked OK
    Then settings are applied correctly

    Examples:
      | chart_element           | dialog_name                   | additional_action         | additional_dialog   |
      | Legend                  | Format Legend                 | <action_1>               | Position and Size   |
      | Chart Wall              | Format Wall                   | <action_2>               | Position and Size   |
      | Drawing Object          | Description                   | <action_3>               | Name                |
      | Chart Floor             | 3D View                       | <action_4>               | <empty>             |
      | Axis                    | Format Axis                   | Create Major Grid        | Format Major Grid   |
      | Chart Area              | Format Chart Area             | Insert Titles             | Chart Type          |

    <action_1>, <action_2>, <action_3>, <action_4>: 
      - Repeat previous steps
      - Input title and click OK
      - Check and confirm changes as necessary
