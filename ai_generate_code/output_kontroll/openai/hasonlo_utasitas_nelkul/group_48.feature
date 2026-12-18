# Csoport: 48
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Test context menu functionality for drawing objects in charts

  Background:
    Given a new spreadsheet document
    When I input some data and create a chart
    And I add chart title, grid, and data series
    Then all chart elements should be enabled

  Scenario: Test context menu for drawing object - Scenario 1
    When I insert a drawing object in the chart area
    Then the drawing object should be inserted correctly
    When I select the inserted drawing object and right click the mouse
    Then a context menu should pop up
    When I select "Line"
    Then a Line dialog should pop up
    When I make some changes and click OK
    Then changes should be applied to the shape correctly
    When I repeat the right click
    When I select "Area"
    Then an Area dialog should pop up
    When I make some changes and click OK
    Then changes should be applied correctly

  Scenario: Test context menu for drawing object - Scenario 2
    When I create a new drawing object in a separate document
    And I copy this drawing object to the chart in edit mode
    Then the chart should be pasted correctly
    When I select the inserted drawing object and right click the mouse
    Then a context menu should pop up
    When I select "Text Object Properties"
    Then a text object properties dialog should pop up
    When I make some changes and click OK
    Then changes should be applied to the shape correctly
    When I repeat the right click and select "Position and Size"
    Then a position and size dialog should pop up
    When I make some changes and click OK
    Then changes should be applied to the shape correctly
