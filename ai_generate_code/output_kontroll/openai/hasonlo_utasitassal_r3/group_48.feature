# Csoport: 48
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Context Menu for Drawing Objects in Chart

  Background:
    Given a new spreadsheet document is created
    And data is inputted to create a chart
    And all chart elements such as title, grid, and data series are enabled

  Scenario Outline: Test context menu for drawing objects
    When a drawing object is <action> in the chart
    And the drawing object is selected and right clicked
    Then the context menu should appear as in the reference image
    When <menu_option> is selected
    Then <dialog> should pop up
    When changes are made and OK is clicked
    Then changes should be applied correctly

  Examples:
    | action                                                 | menu_option                 | dialog                          |
    | inserted correctly                                     | Line                       | Line dialog                     |
    | copied to chart in edit mode                          | Text Object Properties     | Text object properties dialog    |
    | pasted correctly                                       | Position and Size          | Position and Size dialog        |
