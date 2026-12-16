# Cluster: 39
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 39
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-264_Extend_Cell_Cell_Comments_Cell_comment_in_Navigator.html
Feature: Cell Comments Management in Navigator

  Background:
    Given a new spreadsheet is created

  Scenario: Creating, modifying, and deleting cell comments
    When I open Navigator
    Then Navigator opens

    When I create a cell comment for one cell
    Then the cell comment is created, a '+' icon appears in navigator, near Comments node

    When I expand the Comments node
    Then a list of all cell comments contained in the spreadsheet appears underneath the Comments node

    When I create cell comments for some other cells
    Then the cell comment list in Navigator should update properly

    When I double-click on one comment in Navigator
    Then focus moves on related cell

    When I repeat the previous step several times
    Then Ditto

    When I modify some cell comments
    Then cell comments should be modified, and cell comment list in Navigator should update properly

    When I delete some cell comments
    Then cell comments should be deleted, and cell comment list in Navigator should update properly

    When I delete all contents of some cell comments
    Then cell comments should be deleted, and cell comment list in Navigator should update properly

    When I copy then paste some cell comments
    Then cell comments should be properly pasted, and cell comment list in Navigator should update properly

    When I undo several times, then redo several times
    Then undo and redo should perform properly

    When I save and close the file
    Then the file should be saved properly

    When I re-open the file
    Then the file should be saved properly

