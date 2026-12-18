# Cluster: 63
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Delete Contents Functionality in Spreadsheet

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Delete Contents operation
    When I input contents "<contents>" into some cells
    And I create cell comments for some of the cells mentioned above
    And I change text and cell properties for some of the cells mentioned above
    And I <action>
    When I delete contents of selected cells
    Then <expected_result>
    And I undo then redo
    Then Undo and redo should perform properly

    Examples:
      | contents                                              | action                                                 | expected_result                                                                      |
      | normal text, numbers, date, time, formula, etc.    | select a range that covers some input data and objects | Only formulas in selected range are deleted, others should be kept.                 |
      | normal texts, numbers, date, time, Boolean value    | select all cells mentioned in step 2                  | Contents in selected cells should be deleted, cell comments and properties should be kept. |