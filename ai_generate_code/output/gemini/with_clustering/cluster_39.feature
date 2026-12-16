# Cluster: 39
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 39
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-264_Extend_Cell_Cell_Comments_Cell_comment_in_Navigator.html
Feature: Cell comment management in Navigator

  Background:
    Given a new spreadsheet is created
    And the Navigator is opened

  Scenario: Verify cell comment updates in Navigator
    Given a cell comment is created for a cell
    Then a '+' icon appears in the Navigator near the Comments node
    When the Comments node is expanded
    Then a list of all cell comments appears underneath the Comments node
    When multiple cell comments are created for other cells
    Then the cell comment list in the Navigator updates properly
    When a comment is double-clicked in the Navigator
    Then the focus moves to the related cell
    When cell comments are modified
    Then the cell comment list in the Navigator updates properly
    When cell comments are deleted
    Then the cell comment list in the Navigator updates properly
    When contents of cell comments are cleared
    Then the cell comment list in the Navigator updates properly
    When cell comments are copied and pasted
    Then the cell comments are pasted and the Navigator updates properly
    When undo and redo operations are performed
    Then the undo and redo actions perform properly
    When the file is saved and closed
    And the file is re-opened
    Then the file is saved properly

