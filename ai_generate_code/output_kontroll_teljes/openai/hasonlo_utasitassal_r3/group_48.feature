# Csoport: 48
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Test context menu functionality for Drawing Objects

  Background:
    Given I have a new document
    When I input some data and create a chart
    And I add a chart title, grid, and data series 
    Then all chart elements should be enabled

  Scenario Outline: Test context menu on drawing object
    When I insert a drawing object in the chart area
    Then it should be inserted correctly
    When I select the inserted drawing object and right-click the mouse
    Then a context menu should pop up as shown in the picture
    When I select <menu_option>
    Then <dialog> dialog should pop up
    When I make some changes and click OK
    Then changes should be applied correctly

  Examples:
    | menu_option                   | dialog                            |
    | Line                          | Line dialog                       |
    | Area                          | Area dialog                       |
    | Text Object Properties        | Text object properties dialog      |
    | Position and Size            | Position and size dialog          |

  Scenario: Test context menu after pasting a drawing object
    When I create a new SD document
    And I create a drawing object
    And I copy this drawing object to the chart in edit mode
    Then the chart should be pasted correctly
    And I select the inserted drawing object and right-click the mouse
    And I select Text Object Properties
    Then the text object properties dialog should pop up
    When I make some changes and click OK
    Then changes should be applied correctly
    And I repeat step 4 and select Position and Size
    Then the position and size dialog should pop up
    When I make some changes and click OK
    Then changes should be applied correctly
