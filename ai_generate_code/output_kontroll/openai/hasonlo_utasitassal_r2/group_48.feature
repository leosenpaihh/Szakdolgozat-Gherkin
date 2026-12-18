# Csoport: 48
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Chart Context Menu Drawing Object

  Background:
    Given a new spreadsheet document
    When I input some data and create a chart
    And I add chart title, grid, data series etc (All chart element should be enabled)

  Scenario Outline: Test context menu can work well when selecting a Drawing Object
    Given I insert a drawing object in the chart area
    When I select the inserted drawing object and right-click the mouse
    Then a pop-up context menu should appear
    When I select "<menuOption>"
    Then "<dialogType>" dialog should pop up
    When I make some changes and click OK
    Then changes should be applied correctly

  Examples:
    | menuOption                      | dialogType                    |
    | Line                            | Line                          |
    | Area                            | Area                          |
    | Text Object Properties          | Text Object Properties        |
    | Position and Size               | Position and Size             |

  Scenario: Test context menu can work well when selecting a Drawing Object (copy from SD document)
    Given I new a SD document
    And I create a drawing object
    And I copy this drawing object to the chart in SC (in chart edit mode)
    Then the chart is pasted correctly
    And I repeat the steps for other drawing objects as necessary
