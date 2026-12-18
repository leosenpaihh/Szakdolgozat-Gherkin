# Cluster: 51
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Chart Position and Size Dialog Undo Redo

  Background:
    Given a new text document is created
    When a chart of any type is created in the document

  Scenario Outline: Test chart legend position and size dialog undo redo
    Given the <element> inside the new created chart is selected
    When I right click on the <element>
    Then the item 'Position and Size...' should be present in the pop up context menu
    When I choose the item 'Position and Size...'
    Then the 'Position and Size' dialog created correctly
    When I change value inside spin box 'Position X' to '<posX>'
    And I change value inside spin box 'Position Y' to '<posY>'
    And I press the 'Reset' push button
    Then all changes should return to initial values
    When I change the selected point in 'Base Point' to the middle-center one
    And I repeat the previous changes
    When I press the 'OK' push button
    Then the dialog closed correctly
    When I choose item by Main Menu Format-)Position and Size...
    Then the 'Position and Size' dialog created correctly
    When I press the 'Cancel' push button
    Then the dialog closed correctly
    When I press shortcut key 'CTRL'+Z
    Then the modifications should be undone
    When I choose item by Main Menu Edit-)Redo
    Then the modifications undone should be redone

  Examples:
    | element  | posX | posY |
    | Legend   | 4    | 2   |
    | Wall     | 4    | 2   |