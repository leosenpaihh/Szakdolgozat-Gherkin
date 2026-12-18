# Cluster: 51
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Chart element Position and Size dialog with Undo and Redo

  Scenario Outline: Position and Size dialog modifications with Undo and Redo for <element>
    Given a new Text Document is created
    And a chart with any type is created in the new document
    When the <element> inside the chart is selected
    Then the <element> could be selected
    When right click on the <element>
    Then the item 'Position and Size...' is inside the pop up context menu
    When the item 'Position and Size...' is chosen
    Then the 'Position and Size' dialog is created correctly
    When the value inside spin box 'Position X' is changed to '4'
    And the value inside spin box 'Position Y' is changed to '2'
    And the value inside spin box <extra_spin_box> is changed to <extra_value>
    Then <extra_result>
    When the 'Reset' push button is pressed
    Then all changes made in the spin boxes return to initial values
    When the selected point in 'Base Point' is changed to the middle-center one
    And the spin box values are changed again
    When the 'OK' push button is pressed
    Then the dialog is closed correctly
    When the item by Main Menu <menu_path> is chosen
    Then the 'Position and Size' dialog is created correctly
    When the 'Cancel' push button is pressed
    Then the dialog is closed correctly
    When the shortcut key 'CTRL'+Z is pressed
    Then the modifications are undone
    When the item by Main Menu Edit-)Redo is chosen
    Then the modifications undone are redone

    Examples:
      | element | extra_spin_box | extra_value | extra_result | menu_path |
      | Legend | Position X | 4 | | Format-)Position and Size... |
      | Wall | Width | 4 | the value inside spin box 'Height' should be changed to 2.28 | )Format-)Position and Size... |