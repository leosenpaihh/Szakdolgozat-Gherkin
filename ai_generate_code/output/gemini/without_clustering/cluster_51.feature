# Cluster: 51
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
Feature: Writer Chart Legend Position and Size Undo Redo

  Scenario: Verify Undo and Redo functionality for Chart Legend Position and Size
    Given a new text document is created
    And a chart is created in the document
    And the legend inside the chart is selected
    When I right click on the legend
    And I choose the item "Position and Size..."
    Then the "Position and Size" dialog is displayed
    When I change the "Position X" spin box to "4"
    And I change the "Position Y" spin box to "2"
    And I press the "Reset" button
    Then the "Position X" and "Position Y" values return to their initial values
    When I change the "Base Point" to the middle-center position
    And I change the "Position X" spin box to "4"
    And I change the "Position Y" spin box to "2"
    And I press the "OK" button
    Then the dialog is closed
    When I open the "Position and Size" dialog from the "Format" menu
    And I press the "Cancel" button
    Then the dialog is closed
    When I press "CTRL+Z"
    Then the modifications from the previous step are undone
    When I choose "Redo" from the "Edit" menu
    Then the modifications are redone

# Source: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html
Feature: Writer Chart Wall Position and Size Undo Redo

  Background:
    Given a new text document is created
    And a chart is created in the document

  Scenario: Validate Undo and Redo functionality for Chart Wall Position and Size
    Given the wall inside the chart is selected
    When the user opens the Position and Size dialog via context menu
    And the user changes Position X to "4"
    And the user changes Position Y to "2"
    And the user changes Width to "4"
    Then the Height value should be "2.28"
    When the user presses the Reset button
    Then the Position and Size values should return to initial values
    When the user selects the middle-center base point
    And the user changes Position X to "4"
    And the user changes Position Y to "2"
    And the user changes Width to "4"
    And the user presses the OK button
    Then the Position and Size dialog is closed
    When the user opens the Position and Size dialog via Format menu
    And the user presses the Cancel button
    Then the Position and Size dialog is closed
    When the user presses CTRL+Z
    Then the modifications should be undone
    When the user selects Redo from the Edit menu
    Then the modifications should be redone

