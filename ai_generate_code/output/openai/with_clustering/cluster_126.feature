# Cluster: 126
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Chart Position and Size Adjustment

  Background:
    Given I create a new text document

  Scenario Outline: Adjusting position and size in chart
    When I create a chart with any type in the new created document
    And I select the <element> inside the new created chart
    And I right click on the <element>
    And I choose the item 'Position and Size...' from the pop up context menu
    Then the 'Position and Size' dialog is created correctly
    When I change the selected point in 'Base Point' to <basePoint>
    And I change value inside spin box 'Position Y' to <positionY> and leave focus from said spin box
    Then the value inside spin box 'Position Y' changed to <expectedPositionY>
    And I change value inside spin box 'Position X' to <positionX> and leave focus from said spin box
    Then the value inside spin box 'Position X' changed to <expectedPositionX>
    And I change the selected point in 'Base Point' to <basePoint2>
    And I change value inside spin box 'Position Y' to <positionY2> and leave focus from said spin box
    Then the value inside spin box 'Position Y' changed to <expectedPositionY2>
    And I change value inside spin box 'Position X' to <positionX2> and leave focus from said spin box
    Then the value inside spin box 'Position X' changed to <expectedPositionX2>
    When I press the 'Cancel' push button
    Then the dialog closed correctly

  Examples:
    | element | basePoint        | positionY | expectedPositionY | positionX | expectedPositionX | basePoint2        | positionY2 | expectedPositionY2 | positionX2 | expectedPositionX2 |
    | Legend  | bottom-left      | 0         | 0.62             | 0         | 0.81              | middle-center      | 100        | 3.23              | 100        | 5.90              |
    | Wall    | bottom-left      | 0         | 0.62             | 0         | 0.81              | middle-center      | 100        | 3.23              | 100        | 5.90              |
    | Wall    | bottom-left      | 0         | 0.01             | 0         | 0.02              | bottom-left        | 100        | 5.71              | 100        | 5.19              |