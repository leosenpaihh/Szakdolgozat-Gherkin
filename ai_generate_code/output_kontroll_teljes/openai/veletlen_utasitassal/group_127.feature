# Csoport: 127
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html

Feature: Cell Comments and Animation Testing

  Scenario Outline: Verify cell comments operations and animation effects
    Given <Precondition>
    When <Action>
    Then <Expected Result>

    Examples:
      | Precondition                                                                                                                  | Action                                                                                      | Expected Result                                       |
      | New a spreadsheet.                                                                                                           | The spreadsheet is created.                                                               | New spreadsheet is created.                          |
      | Create comments for some cells in a range, say create comments for cells C6~F8.                                          | Cell comments creation for specified cells.                                               | Cell comments should be created.                     |
      | Select the cell range mentioned in step 2, then merge them.                                                                  | Merging the selected cells.                                                                | Selected cells should be merged properly.            |
      | Modify cell comment of the merged cell.                                                                                     | Modifying the cell comment of the merged cell.                                            | Cell comment should be modified.                     |
      | Split the merged cell.                                                                                                       | Splitting the merged cell.                                                                  | Cell should be split properly.                        |
      | Undo several times, then redo several times.                                                                                 | Performing undo and redo operations.                                                       | Undo and redo should perform properly.               |
      | Save and close file.                                                                                                         | The file is saved and closed.                                                               | File should be saved properly.                        |
      | Re-open the file.                                                                                                            | Re-opening the saved file.                                                                   | File should be saved properly.                        |
      | Open the sample document FFCMS2007FFCSD_Animation_Blink0010.pptx from svn in MS PowerPoint 2007.                         | Playing the opened document by main menu or pressing F5.                                   | Animation effect is displayed.                        |
      | Open the same document in AOO.                                                                                               | Attempting to open the document.                                                            | It can be opened successfully.                        |
      | Play the document in AOO by main menu or pressing F5.                                                                       | Playing the document.                                                                        | Displays same animation effect as MS PowerPoint.     |
