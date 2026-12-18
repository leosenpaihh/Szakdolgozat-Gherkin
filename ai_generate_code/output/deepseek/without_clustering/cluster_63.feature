# Cluster: 63
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
Feature: Delete Contents - Delete Formula

  Scenario: Verify that Delete Contents works properly when deleting formulas
    Given a new spreadsheet is created
    When contents including normal text, numbers, date, time, and formula are input into some cells
    And cell comments are created for some of the cells
    And text and cell properties are changed for some of the cells
    And objects including drawing object, graphic, and chart are inserted into the sheet
    And a range is selected that covers some input data and some of the inserted objects
    And contents of selected cells are deleted
    Then the Delete Contents dialog opens
    When "Formula" is selected and other options are deselected, then OK button is clicked
    Then only formulas in the selected range are deleted and others are kept
    And contents and objects out of the selected range are not impacted
    When undo then redo is performed
    Then undo and redo perform properly

# Source: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html
Feature: Extend Cell Delete Contents Delete directly Normal contents only
  To verify that Delete Contents works properly - normal contents.

  Scenario: Delete contents of selected cells with normal contents
    Given New a spreadsheet.
    Then New spreadsheet is created.
    Given Input contents (including normal texts, numbers, date, time, Boolean value, fraction, etc.) into some cells.
    Then Contents should be input properly.
    Given Create cell comments for some of the cells mentioned above.
    Then Cell comments should be created properly.
    Given Change text and cell properties for some of the cells mentioned above.
    Then Properties should be changed properly.
    Given Select all cells mentioned in step 2.
    Then Cells are selected.
    When Delete contents of selected cells.
    Then Contents in selected cells should be deleted, cell comments and properties should be kept.
    When Undo, then redo.
    Then Undo and redo should perform properly.

