# Cluster: 51
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
Feature: Writer Chart Legend Position and Size Dialog Undo Redo

Scenario: Undo and redo legend position and size modifications
Given a new Text Document is created
And a chart with any type is created in the new created document
And the legend inside the new created chart is selected
When the legend is right-clicked
Then the item 'Position and Size...' is shown inside the pop up context menu
When the item 'Position and Size...' is chosen
Then the 'Position and Size' dialog is created correctly
When the value inside spin box 'Position X' is changed to '4'
And the value inside spin box 'Position Y' is changed to '2'
And the 'Reset' push button is pressed
Then all changes in step 6-7 return to initial values
When the selected point in 'Base Point' is changed to the middle-center one
And step 6-7 is repeated
And the 'OK' push button is pressed
Then the dialog is closed correctly
When item by Main Menu Format->Position and Size... is chosen
Then the 'Position and Size' dialog is created correctly
When the 'Cancel' push button is pressed
Then the dialog is closed correctly
When short cut key 'CTRL'+Z is pressed
Then the modifications in step 11 are undone
When item by Main Menu Edit->Redo is chosen
Then the modifications undone in 14 are redone

# Source: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html
Feature: Writer Chart Wall Position and Size Dialog Undo Redo

  Scenario: Verify position and size dialog changes with reset, cancel, undo, and redo
    Given a new Text Document
    And a chart with any type is created in the new document
    When the Wall inside the new chart is selected
    Then the Wall is selected
    When right clicking on the Wall
    Then the item 'Position and Size...' is in the pop up context menu
    When choosing the item 'Position and Size...'
    Then the 'Position and Size' dialog is created correctly
    When changing the value inside spin box 'Position X' to '4'
    And changing the value inside spin box 'Position Y' to '2'
    And changing the value inside spin box 'Width' to '4'
    Then the value inside spin box 'Height' should be changed to 2.28
    When pressing the 'Reset' push button
    Then all changes return to initial values
    When changing the selected point in 'Base Point' to the middle-center one
    And repeating the changes to Position X, Position Y, and Width
    When pressing the 'OK' push button
    Then the dialog is closed correctly
    When choosing 'Position and Size...' from the Main Menu Format
    Then the 'Position and Size' dialog is created correctly
    When pressing the 'Cancel' push button
    Then the dialog is closed correctly
    When pressing the shortcut key 'CTRL'+Z
    Then the modifications should be undone
    When choosing Redo from the Main Menu Edit
    Then the modifications should be redone

