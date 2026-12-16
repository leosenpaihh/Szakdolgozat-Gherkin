# Cluster: 48
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Chart Context Menu Drawing Object

  Scenario: Test context menu for drawing object in chart
    Given a new sc document with data and a created chart
    And all chart elements (title, grid, data series) are enabled
    And a drawing object is inserted in the chart area
    When the inserted drawing object is selected and right-clicked
    Then a context menu pops up
    When Line is selected
    Then a Line dialog pops up
    When changes are made and OK is clicked
    Then the changes are applied to the shape correctly
    When the drawing object is right-clicked again and Area is selected
    Then an Area dialog pops up
    When changes are made and OK is clicked
    Then the changes are applied correctly

  Scenario: Test context menu for copied drawing object in chart
    Given a new sc document with data and a created chart
    And all chart elements (title, grid, data series) are enabled
    And a drawing object is created in a new SD document and copied to the chart in SC in chart edit mode
    When the inserted drawing object is selected and right-clicked
    Then a context menu pops up
    When Text Object Properties is selected
    Then the text object properties dialog pops up
    When changes are made and OK is clicked
    Then the changes are applied to the shape correctly
    When the drawing object is right-clicked again and Position and Size is selected
    Then the position and size dialog pops up
    When changes are made and OK is clicked
    Then the changes are applied to the shape correctly