# Cluster: 63
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
Feature: Verify Delete Contents functionality for formulas

  Background:
    Given a new spreadsheet is created
    And contents (including normal text, numbers, date, time, formula, etc.) are input properly
    And cell comments are created properly for some cells
    And text and cell properties are changed properly for some cells
    And some objects (drawing object, graphic, chart, etc.) are inserted

  Scenario: Delete formula contents
    Given a range that covers some input data and some of the inserted objects is selected
    When the contents of the selected cells are deleted
    Then the Delete Contents dialog opens
    When "Formula" is selected and other options are deselected, then the OK button is clicked
    Then only formulas in the selected range are deleted, others should be kept
    And contents and objects out of the selected range should not be impacted
    When undo is performed
    Then undo should perform properly
    When redo is performed
    Then redo should perform properly

# Source: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html
Feature: Delete Contents Functionality

  Background:
    Given a new spreadsheet is created
    And contents (including normal texts, numbers, date, time, Boolean value, fraction, etc.) are input into some cells
    And cell comments are created for some of the cells mentioned above
    And text and cell properties are changed for some of the cells mentioned above
    And all cells mentioned in step 2 are selected

  Scenario: Verifying Delete Contents works properly for normal contents
    When the contents of the selected cells are deleted
    Then the contents in the selected cells should be deleted
    And cell comments and properties should be kept
    When an undo action is performed
    Then the contents should be restored
    When a redo action is performed
    Then the deletion should be reapplied

