# Csoport: 51
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html

Feature: Writer Chart Position and Size Dialog Undo Redo

  Scenario Outline: Position and Size dialog for legend with undo and redo
    Given a new Text Document is created
    And a chart with any type is created in the new document
    And the <element> inside the new chart is selected
    When right clicking on the <element>
    Then the item 'Position and Size...' is inside the pop up context menu
    When choosing the item 'Position and Size...'
    Then the 'Position and Size' dialog is created correctly
    When changing value inside spin box 'Position X' to '4'
    And changing value inside spin box 'Position Y' to '2'
    And pressing the 'Reset' push button
    Then all changes return to initial values
    When changing the selected point in 'Base Point' to the middle-center one
    And repeating the change of 'Position X' to '4' and 'Position Y' to '2'
    And pressing the 'OK' push button
    Then the dialog is closed correctly
    When choosing item by Main Menu Format-Position and Size...
    Then the 'Position and Size' dialog is created correctly
    When pressing the 'Cancel' push button
    Then the dialog is closed correctly
    When pressing short cut key 'CTRL'+Z
    Then the modifications should be undone
    When choosing item by Main Menu Edit-Redo
    Then the modifications undone should be redone

    Examples:
      | element |
      | legend  |
      | wall    |

  Scenario Outline: Position and Size dialog width change affects height
    Given a new Text Document is created
    And a chart with any type is created in the new document
    And the <element> inside the new chart is selected
    When right clicking on the <element>
    Then the item 'Position and Size...' is inside the pop up context menu
    When choosing the item 'Position and Size...'
    Then the 'Position and Size' dialog is created correctly
    When changing value inside spin box 'Position X' to '4'
    And changing value inside spin box 'Position Y' to '2'
    And changing value inside spin box 'Width' to '4'
    Then the value inside spin box 'Height' should be changed to 2.28
    When pressing the 'Reset' push button
    Then all changes return to initial values
    When changing the selected point in 'Base Point' to the middle-center one
    And repeating the change of 'Position X' to '4', 'Position Y' to '2', and 'Width' to '4'
    And pressing the 'OK' push button
    Then the dialog is closed correctly
    When choosing item by Main Menu Format-Position and Size...
    Then the 'Position and Size' dialog is created correctly
    When pressing the 'Cancel' push button
    Then the dialog is closed correctly
    When pressing short cut key 'CTRL'+Z
    Then the modifications should be undone
    When choosing item by Main Menu Edit-Redo
    Then the modifications undone should be redone

    Examples:
      | element |
      | wall    |
