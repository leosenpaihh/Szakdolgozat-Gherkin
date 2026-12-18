# Csoport: 51
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html

Feature: Chart Position and Size Dialog Undo Redo

  Background:
    Given a new Text Document is created
    And a chart of any type is created in the new document

  Scenario Outline: Test Position and Size dialog for <item>
    Given <item> is selected in the chart
    When I right click on <item>
    Then the item 'Position and Size...' should be present in the pop-up context menu
    When I choose the item 'Position and Size...'
    Then the 'Position and Size' dialog should be created correctly
    When I change the value inside spin box 'Position X' to '4'
    And I change the value inside spin box 'Position Y' to '2'
    And I <size_change>
    And I press the 'Reset' push button
    Then all changes should return to initial values
    When I change the selected point in 'Base Point' to the middle-center one
    And I repeat the previous change steps
    When I press the 'OK' push button
    Then the dialog should close correctly
    When I choose the item by Main Menu Format-Position and Size...
    Then the 'Position and Size' dialog should be created correctly
    When I press the 'Cancel' push button
    Then the dialog should close correctly
    When I press shortcut key 'CTRL'+Z
    Then the modifications should be undone
    When I choose the item by Main Menu Edit-Redo
    Then the modifications undone should be redone
    And I mark this as Manual with Importance:

  Examples:
    | item      | size_change                                                      |
    | Legend    | change value inside spin box 'Width' to '4'                    |
    | Wall      | change value inside spin box 'Width' to '4' and 'Height' to '2.28' |
