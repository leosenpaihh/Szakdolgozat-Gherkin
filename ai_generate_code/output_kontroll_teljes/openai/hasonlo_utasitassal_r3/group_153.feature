# Csoport: 153
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: Cell Comments Management

  Background:
    Given a new spreadsheet

  Scenario Outline: Create, modify, hide, show, and delete cell comments properly
    When <action>
    Then <expected_result>

    Examples:
      | action                                                         | expected_result                                                             |
      | a new spreadsheet is created                                   | New spreadsheet is created.                                                |
      | create cell comment for one cell                               | Cell comment should be created and hid properly.                          |
      | select the cell and copy it                                    |                                                                          |
      | focus on another cell then paste                                | Cell comment should be pasted properly.                                   |
      | repeat steps 2 to 4 several times                              | Ditto.                                                                   |
      | undo several times, then redo several times                    | Undo and redo should perform properly.                                    |
      | save and close file                                            |                                                                          |
      | re-open the file                                               | File should be saved properly.                                            |

  Scenario Outline: Merge and split cells after creating comments
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                         | expected_result                                                             |
      | a new spreadsheet is created                                                   | New spreadsheet is created.                                                |
      | create comments for some cells in the range C6~F8                              | Cell comments should be created.                                          |
      | select the cell range then merge them                                          | Selected cells should be merged properly, and cell comment should be one of the first cell in original range. |
      | modify cell comment of the merged cell                                         | Cell comment should be modified.                                          |
      | split the merged cell                                                          | Cell should be split properly, and cell comments were deleted except the one of the first cell in the range. |
      | undo several times, then redo several times                                    | Undo and redo should perform properly.                                    |
      | save and close file                                                            |                                                                          |
      | re-open the file                                                               | File should be saved properly.                                            |

  Scenario Outline: Create cell comments for merged cells
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                         | expected_result                                                             |
      | a new spreadsheet is created                                                   | New spreadsheet is created.                                                |
      | merge some cells                                                               | Selected cells should be merged properly.                                  |
      | focus on the merged cell then create cell comment for it                      | Cell comment should be created properly.                                   |
      | split the merged cell                                                          | The merged cell should be properly split, cell comment moves to the first cell in original cell range. |
      | undo several times, then redo several times                                    | Undo and redo should perform properly.                                    |
      | save and close file                                                            |                                                                          |
      | re-open the file                                                               | File should be saved properly.                                            |
