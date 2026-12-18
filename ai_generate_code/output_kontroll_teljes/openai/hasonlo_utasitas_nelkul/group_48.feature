# Csoport: 48
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Test context menu functionality for drawing objects in charts

  Background: 
    Given a new spreadsheet document is created
    And data is inputted to create a chart
    And a chart title, grid, and data series are added

  Scenario: Test context menu when selecting a drawing object
    Given a drawing object is inserted in the chart area
    When the inserted drawing object is selected and right-clicked
    Then a context menu should pop up
    When "Line" is selected
    Then a Line dialog should pop up
    When changes are made and OK is clicked
    Then changes should be applied to the shape correctly
    When the insert drawing object is selected and right-clicked again
    When "Area" is selected
    Then an Area dialog should pop up
    When changes are made and OK is clicked
    Then changes should be applied correctly

  Scenario: Test context menu for copying drawing object to chart
    Given a new SD document is created
    And a drawing object is created
    When the drawing object is copied to the chart in the spreadsheet (in chart edit mode)
    Then the chart should be pasted correctly
    When the inserted drawing object is selected and right-clicked
    Then a context menu should pop up
    When "Text Object Properties" is selected
    Then a text object properties dialog should pop up
    When changes are made and OK is clicked
    Then changes should be applied to the shape correctly
    When the insert drawing object is selected and right-clicked again
    When "Position and Size" is selected
    Then a position and size dialog should pop up
    When changes are made and OK is clicked
    Then changes should be applied to the shape correctly
