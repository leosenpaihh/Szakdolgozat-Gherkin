# Cluster: 51
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
Feature: Chart Legend Position and Size Undo/Redo Functionality

  Background:
    Given New a Text Document
    And Create a chart with any type in the new created document
    And Select the legend inside the new created chart

  Scenario: Test Position and Size Dialog
    When Right click on the legend
    Then The item 'Position and Size...' should be available inside the pop up context menu
    When Choose the item 'Position and Size...' item
    Then The 'Position and Size' dialog should be created correctly
    When Change value inside spin box 'Position X' to '4'
    And Change value inside spin box 'Position Y' to '2'
    When Press the 'Reset' push button
    Then All changes in step 6-7 should return to initial values
    When Change the selected point in 'Base Point' to the middle-center one
    And Repeat step 6-7
    When Press the 'OK' push button
    Then The dialog should close correctly
    When Choose item by Main Menu Format-)Position and Size...
    Then The 'Position and Size' dialog should be created correctly
    When Press the 'Cancel' push button
    Then The dialog should close correctly
    When Press short cut key 'CTRL'+Z
    Then The modifications in step 11 should be undone
    When Choose item by Main Menu Edit-)Redo
    Then The modifications undone in step 14 should be redone

# Source: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html
Feature: Chart Wall Position and Size Dialog Undo/Redo Functionality

  Background:
    Given a new text document is created
    And a chart of any type is created in the new document

  Scenario: Verify undo and redo functionality for the position and size dialog
    Given the Wall inside the new created chart is selected
    When I right click on the Wall
    Then the item 'Position and Size...' should be present in the pop-up context menu
    When I choose the item 'Position and Size...'
    Then the 'Position and Size' dialog should be created correctly
    When I change the value inside the spin box 'Position X' to '4'
    And I change the value inside the spin box 'Position Y' to '2'
    And I change the value inside the spin box 'Width' to '4'
    Then the value inside spin box 'Height' should be changed to 2.28
    When I press the 'Reset' push button
    Then all changes from the previous steps should return to initial values
    When I change the selected point in 'Base Point' to the middle-center point
    And I repeat the previous changes
    When I press the 'OK' push button
    Then the dialog should close correctly
    When I choose the item from Main Menu -> Format -> Position and Size...
    Then the 'Position and Size' dialog should be created correctly
    When I press the 'Cancel' push button
    Then the dialog should close correctly
    When I press the shortcut key 'CTRL' + 'Z'
    Then the modifications should be undone
    When I choose the item from Main Menu -> Edit -> Redo
    Then the modifications undone should be redone
    And the importance is noted as 'Manual'

