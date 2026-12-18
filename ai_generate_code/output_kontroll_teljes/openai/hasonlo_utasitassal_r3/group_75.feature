# Csoport: 75
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html

Feature: Automatic Fill Functionality

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Fill direction functionality
    When <action>
    Then <expected_result>

  Examples:
    | action                                                                                     | expected_result                                                                                                    |
    | Select some cells in one column, then choose 'Edit -) Fill'.                             | Left menu item should be disabled.                                                                                 |
    | Input data, texts into some cells (in one column, or several columns), then select a range that covers these cells. | Contents are input properly.                                                                                       |
    | Choose 'Edit -) Fill -) Left'.                                                            | Selected range is properly filled - contents of the far right cells are copied into those to the left, original contents in those cells are overwritten. |
    | Repeat steps 3 and 4 several times, try different contents and different cell ranges.     | Ditto.                                                                                                            |
    | Undo several times, then redo several times.                                              | Undo and redo should perform properly.                                                                             |
    | Save and close file.                                                                        |                                                                                                                  |
    | Re-open the file.                                                                          | Filled contents should be saved properly.                                                                          |

  Scenario Outline: Fill direction up functionality
    When <action>
    Then <expected_result>

  Examples:
    | action                                                                                     | expected_result                                                                                                    |
    | Select some cells in one row, then choose 'Edit -) Fill'.                                | Up menu item should be disabled.                                                                                  |
    | Input data, texts into some cells (in one row, or several rows), then select a range that covers these cells. | Contents are input properly.                                                                                       |
    | Choose 'Edit -) Fill -) Up'.                                                               | Selected range is properly filled - contents of the bottom most cells are copied into those selected above, original contents in those cells are overwritten. |
    | Repeat steps 3 and 4 several times, try different contents and different cell ranges.     | Ditto.                                                                                                            |
    | Undo several times, then redo several times.                                              | Undo and redo should perform properly.                                                                             |
    | Save and close file.                                                                        |                                                                                                                  |
    | Re-open the file.                                                                          | Filled contents should be saved properly.                                                                          |
