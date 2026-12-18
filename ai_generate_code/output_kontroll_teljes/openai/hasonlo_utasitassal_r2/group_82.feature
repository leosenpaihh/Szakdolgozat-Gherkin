# Csoport: 82
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html

Feature: Cell Properties Alignment

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify text cell properties alignment
    When I <action>
    Then <expected_result>

    Examples:
      | action                                                                                               | expected_result                                                                       |
      | input many texts into a cell, so that texts cannot display completely in one cell, then select the cell |                                                                                     |
      | enter 'Format Cells' dialog then active Alignment tab page                                             |                                                                                     |
      | click on Shrink to fit cell size several times                                                         | State of Shrink to fit cell size changes between 'Checked' and 'Unchecked'.          |
      | check on Shrink to fit cell size, then click OK button                                               | Texts in selected cell display properly.                                              |
      | select a cell range which covers the cell mentioned in step 2                                         | Cells are selected.                                                                   |
      | check Shrink to fit cell size in Text and Cell Properties dialog                                        | 1. State of Shrink to fit cell size is 'Don't care' if there are more than one states in selected cells. |
      | click on Shrink to fit cell size several times                                                         | State of Shrink to fit cell size changes among 'Checked', 'Unchecked' and 'Don't care'. |
      | set Shrink to fit cell size as 'Don't care' then click OK button                                       | Cells in selected range should keep original state respectively.                     |
      | repeat steps 6 and 7, then set Shrink to fit cell size as 'Unchecked' and click OK button             | None cell in selected range is shrank.                                               |
      | repeat steps 6 and 7, then set Shrink to fit cell size as 'Checked' and click OK button                | All cells in selected range are shrank.                                             |
      | undo several times, then redo several times                                                            | Undo and redo should perform properly.                                               |
      | save and close file                                                                                    |                                                                                     |
      | re-open the file and check                                                                             | Shrank states should be saved properly.                                             |

  Scenario Outline: Verify Asian layout mode
    When I <action>
    Then <expected_result>

    Examples:
      | action                                                                                               | expected_result                                                                       |
      | check on 'Show UI elements for East Asian writings' in Tools -) Options -) Language Settings -) Languages |                                                                                     |
      | input some contents into some cells, then select the cells                                           |                                                                                     |
      | enter 'Format Cells' dialog then active Alignment tab page                                             |                                                                                     |
      | click on Vertically stacked several times                                                               | State of Vertically stacked changes between 'Checked' and 'Unchecked'. and Text degrees and Reference edge are disabled when Vertically stacked is checked. |
      | check on Vertically stacked, then click OK button                                                      | Texts in selected cells should be vertically stacked.                                 |
      | select some cells mentioned in step 3, then enter Text and Cell Properties dialog and active Alignment tab page |                                                                                     |
      | click on Asian layout mode several times                                                                | State of Asian layout mode changes between 'Checked' and 'Unchecked'.                |
      | check on Asian layout mode, then click OK button                                                       | Texts in selected cells should display properly.                                      |
      | select all cells mentioned in step 2                                                                   |                                                                                     |
      | check Asian layout mode in 'Format Cells' dialog                                                      | 1. State of Asian layout mode is 'Don't care' if there are more than one states in selected cells. |
      | click on Asian layout mode several times                                                                 | State of Asian layout mode changes among 'Checked', 'Unchecked' and 'Don't care'.     |
      | set Asian layout mode as 'Don't care' then click OK button                                              | Cells in selected range should keep original state respectively.                     |
      | repeat steps 6 and 7, then set Vertically stacked as 'Unchecked' and click OK button                   | None cell in selected range is in Asian layout mode.                                 |
      | repeat steps 6 and 7, then set Vertically stacked as 'Checked' and click OK button                     | All cells in selected range are in Asian layout mode.                                 |
      | undo several times, then redo several times                                                            | Undo and redo should perform properly.                                               |
      | save and close file                                                                                    |                                                                                     |
      | re-open the file and check                                                                             | Vertically stacked states should be saved properly.                                   |
