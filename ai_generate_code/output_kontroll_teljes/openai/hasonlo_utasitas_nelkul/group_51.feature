# Csoport: 51
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html

Feature: Chart Position and Size Dialog Undo Redo

  Background:
    Given a new text document is created

  Scenario: Legends Position and Size Dialog Undo Redo
    When a chart with any type is created in the new document
    And the legend inside the chart is selected
    And I right click on the legend
    Then the item 'Position and Size...' is displayed in the pop up context menu
    When I choose the item 'Position and Size...'
    Then the 'Position and Size' dialog is created correctly
    When I change the value inside spin box 'Position X' to '4'
    And I change the value inside spin box 'Position Y' to '2'
    When I press the 'Reset' push button
    Then all changes in previous steps return to initial values
    When I change the selected point in 'Base Point' to the middle-center one
    And I repeat the previous steps
    When I press the 'OK' push button
    Then the dialog closes correctly
    When I choose item by Main Menu Format-)Position and Size...
    Then the 'Position and Size' dialog is created correctly
    When I press the 'Cancel' push button
    Then the dialog closes correctly
    When I press shortcut key 'CTRL'+Z
    Then the modifications are undone
    When I choose item by Main Menu Edit-)Redo
    Then the modifications are redone

  Scenario: Wall Position and Size Dialog Undo Redo
    When a chart with any type is created in the new document
    And the Wall inside the chart is selected
    And I right click on the Wall
    Then the item 'Position and Size...' is displayed in the pop up context menu
    When I choose the item 'Position and Size...'
    Then the 'Position and Size' dialog is created correctly
    When I change the value inside spin box 'Position X' to '4'
    And I change the value inside spin box 'Position Y' to '2'
    And I change the value inside spin box 'Width' to '4'
    Then the value inside spin box 'Height' should be changed to 2.28
    When I press the 'Reset' push button
    Then all changes in previous steps return to initial values
    When I change the selected point in 'Base Point' to the middle-center one
    And I repeat the previous steps
    When I press the 'OK' push button
    Then the dialog closes correctly
    When I choose item by Main Menu-)Format-)Position and Size...
    Then the 'Position and Size' dialog is created correctly
    When I press the 'Cancel' push button
    Then the dialog closes correctly
    When I press shortcut key 'CTRL'+Z
    Then the modifications are undone
    When I choose item by Main Menu-)Edit-)Redo
    Then the modifications are redone
