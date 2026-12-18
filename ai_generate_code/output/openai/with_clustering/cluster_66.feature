# Cluster: 66
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Table Column Width Adjustment

  Background: 
    Given a newly created text document

  Scenario Outline: Adjust column width of a nested table
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                      | expected_result                                                        |
      | Create a table, insert another table in a cell, input some data in inner table            |                                                                    |
      | Select menu Table-)AutoFit-)Column Width                                                  | The Column width dialog pops up                                        |
      | Modify width, OK                                                                           | Set correctly                                                        |
      | Move cursor to the inner table, change column width, select menu Table-)AutoFit-)Optimal Column Width | The column width is adjusted to match the contents of the cell       |
      | Undo/Redo                                                                                  | Successfully                                                         |