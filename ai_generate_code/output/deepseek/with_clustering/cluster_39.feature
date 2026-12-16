# Cluster: 39
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 39
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-264_Extend_Cell_Cell_Comments_Cell_comment_in_Navigator.html
Feature: Cell Comments in Navigator

  Scenario: Verify cell comments can be created, modified, hidden, shown, and deleted properly with Navigator updates
    Given a new spreadsheet is created
    When the Navigator is opened
    And a cell comment is created for one cell
    Then the cell comment is created and a plus icon appears in the Navigator near the Comments node
    When the Comments node is expanded
    Then a list of all cell comments contained in the spreadsheet appears underneath the Comments node
    When cell comments are created for some other cells
    Then the cell comment list in the Navigator updates properly
    When one comment in the Navigator is double-clicked
    Then focus moves to the related cell
    When the previous step is repeated several times
    Then focus moves to the related cell each time
    When some cell comments are modified
    Then the cell comments are modified and the cell comment list in the Navigator updates properly
    When some cell comments are deleted
    Then the cell comments are deleted and the cell comment list in the Navigator updates properly
    When all contents of some cell comments are deleted
    Then the cell comments are deleted and the cell comment list in the Navigator updates properly
    When some cell comments are copied and pasted
    Then the cell comments are properly pasted and the cell comment list in the Navigator updates properly
    When undo is performed several times and redo is performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is re-opened
    Then the file is saved properly

