# Csoport: 153
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: Cell Comment Management

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify cell comments functionality
    When <action>
    Then <expectedResult>

    Examples:
      | action                                                                             | expectedResult                                                                                       |
      | Create cell comment for one cell.                                                 | Cell comment should be created and hid properly.                                                   |
      | Select the cell and copy it.                                                      |                                                                                                    |
      | Focus on another cell then paste.                                                 | Cell comment should be pasted properly.                                                             |
      | Repeat steps 2 to 4 several times.                                                | Ditto.                                                                                            |
      | Undo several times, then redo several times.                                      | Undo and redo should perform properly.                                                            |
      | Save and close file.                                                              |                                                                                                    |
      | Re-open the file.                                                                  | File should be saved properly.                                                                    |

  Scenario Outline: Verify merge and split cell comments
    When <action>
    Then <expectedResult>

    Examples:
      | action                                                                                                                                    | expectedResult                                                                                                           |
      | Create comments for some cells in a range, say create comments for cells C6~F8.                                                        | Cell comments should be created.                                                                                     |
      | Select the cell range mentioned in step 2, then merge them.                                                                             | Selected cells should be merged properly, and cell comment of the merged cell should be the one of the first cell in original cell range. |
      | Modify cell comment of the merged cell.                                                                                                   | Cell comment should be modified.                                                                                     |
      | Split the merged cell.                                                                                                                     | Cell should be split properly, and cell comments were deleted except the one of the first cell in the range.          |

  Scenario Outline: Verify creating comment for merged cell
    When <action>
    Then <expectedResult>

    Examples:
      | action                                                                                   | expectedResult                                                                                       |
      | Merge some cells.                                                                       | Selected cells should be merged properly.                                                             |
      | Focus on the merged cell, then create cell comment for it.                             | Cell comment should be created properly.                                                              |
      | Split the merged cell.                                                                   | The merged cell should be properly split, cell comment moves to the first cell in original cell range. |
      | Undo several times, then redo several times.                                           | Undo and redo should perform properly.                                                                |
      | Save and close file.                                                                     |                                                                                                    |
      | Re-open the file.                                                                       | File should be saved properly.                                                                        |
