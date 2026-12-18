# Csoport: 25
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: Chart Wall Transparency Tab

  Background:
    Given a new text document is created
    When the user goes to the main menu, selects Insert -> Object -> Chart and creates a 2D chart
    And the user double clicks on the chart to trigger the Chart Wall dialogue

  Scenario Outline: Adjusting chart transparency
    Given the user goes to Area tab and selects color from drop down combo box from Fill
    And the user goes to Transparency tab
    And the user selects "<transparency_mode>"
    Then verify the transparency is applied correctly
    When the user selects gradient radio button and changes the type, CenterX, CenterY, Angle, Border, Start Value and End Value for the area
    Then verify the style changes accordingly
    When the user clicks on "<button>"
    Then verify the undo and redo works correctly

  Examples:
    | transparency_mode                      | button |
    | no transparency                        | CANCEL |
    | no transparency                        | OK     |
    | select transparency and change value   | CANCEL |
    | select transparency and change value   | OK     |
    | select gradient                        | CANCEL |
    | select gradient                        | OK     |
    | select hatching                       | CANCEL |
    | select hatching                       | OK     |
    | select bitmap                         | CANCEL |
    | select bitmap                         | OK     |
