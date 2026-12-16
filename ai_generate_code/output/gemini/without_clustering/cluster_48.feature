# Cluster: 48
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
Feature: Chart Context Menu Drawing Object

  Scenario: Test context menu can work well when selecting a drawing object
    Given I have a new spreadsheet document
    And I input data and create a chart
    And I add chart title, grid, and data series
    When I insert a drawing object in the chart area
    Then the drawing object should be inserted correctly
    When I select the inserted drawing object and right click
    Then the context menu should pop up
    When I select Line from the context menu
    Then the Line dialog should pop up
    When I make changes in the Line dialog and click OK
    Then the changes should be applied to the shape correctly
    When I select the drawing object and right click again
    And I select Area from the context menu
    Then the Area dialog should pop up
    When I make changes in the Area dialog and click OK
    Then the changes should be applied to the shape correctly

# Source: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html
Feature: Chart Context Menu Drawing Object

  Scenario: Test context menu can work well when selecting a Drawing Object
    Given a new spreadsheet document with input data
    And a chart is created with a title, grid, and data series
    And a new drawing document containing a drawing object
    When the drawing object is copied and pasted into the chart while in chart edit mode
    Then the drawing object is pasted correctly
    When the inserted drawing object is selected and right-clicked
    Then a context menu is displayed
    When "Text Object Properties" is selected from the context menu
    Then the text object properties dialog pops up
    When changes are made to the properties and "OK" is clicked
    Then the changes are applied to the shape correctly
    When the drawing object is right-clicked again and "Position and Size" is selected
    Then the position and size dialog pops up
    When changes are made to the position and size and "OK" is clicked
    Then the changes are applied to the shape correctly

