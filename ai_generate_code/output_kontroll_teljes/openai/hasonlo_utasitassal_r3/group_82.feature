# Csoport: 82
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html

Feature: Cell Properties Alignment Testing

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Validate Shrink to Fit Cell Size
    When <action>
    Then <expected_result>

    Examples:
      | action                                                          | expected_result                                               |
      | Input many texts into a cell, so that texts cannot display completely in one cell, then select the cell. |                                                            |
      | Enter 'Format Cells' dialog then activate Alignment tab page.  |                                                            |
      | Click on Shrink to fit cell size several times.                | State of Shrink to fit cell size changes between 'Checked' and 'Unchecked'. |
      | Check on Shrink to fit cell size, then click OK button.        | Texts in selected cell display properly.                     |
      | Select a cell range which covers the cell mentioned in step 2. | Cells are selected.                                         |
      | Check Shrink to fit cell size in Text and Cell Properties dialog. | 1. State of Shrink to fit cell size is 'Don't care' if there are more than one states in selected cells. |
      | Click on Shrink to fit cell size several times.                | State of Shrink to fit cell size changes among 'Checked', 'Unchecked' and 'Don't care'. |
      | Set Shrink to fit cell size as 'Don't care' then click OK button. | Cells in selected range should keep original state respectively. |
      | Repeat steps 6 and 7, then set Shrink to fit cell size as 'Unchecked' and click OK button. | None cell in selected range is shrank.                     |
      | Repeat steps 6 and 7, then set Shrink to fit cell size as 'Checked' and click OK button. | All cells in selected range are shrank.                    |
      | Undo several times, then redo several times.                   | Undo and redo should perform properly.                      |
      | Save and close file.                                           |                                                            |
      | Re-open the file and check.                                    | Shrank states should be saved properly.                     |

  Scenario Outline: Validate Asian Layout Mode
    When <action>
    Then <expected_result>

    Examples:
      | action                                                          | expected_result                                               |
      | Check on 'Show UI elements for East Asian writings' in Tools -) Options -) Language Settings -) Languages. |                                                            |
      | Input some contents into some cells, then select the cells.   |                                                            |
      | Enter 'Format Cells' dialog then activate Alignment tab page.  |                                                            |
      | Click on Vertically stacked several times.                     | State of Vertically stacked changes between 'Checked' and 'Unchecked' and Text degrees and Reference edge are disabled when Vertically stacked is checked. |
      | Check on Vertically stacked, then click OK button.             | Texts in selected cells should be vertically stacked.       |
      | Select some cells mentioned in step 3, then enter Text and Cell Properties dialog and activate Alignment tab page. |                                                            |
      | Click on Asian layout mode several times.                      | State of Asian layout mode changes between 'Checked' and 'Unchecked'. |
      | Check on Asian layout mode, then click OK button.             | Texts in selected cells should display properly.            |
      | Select all cells mentioned in step 2.                          |                                                            |
      | Check Asian layout mode in 'Format Cells' dialog.              | 1. State of Asian layout mode is 'Don't care' if there are more than one states in selected cells. |
      | Click on Asian layout mode several times.                      | State of Asian layout mode changes among 'Checked', 'Unchecked' and 'Don't care'. |
      | Set Asian layout mode as 'Don't care' then click OK button.    | Cells in selected range should keep original state respectively. |
      | Repeat steps 6 and 7, then set Vertically stacked as 'Unchecked' and click OK button. | None cell in selected range is in Asian layout mode.       |
      | Repeat steps 6 and 7, then set Vertically stacked as 'Checked' and click OK button. | All cells in selected range are in Asian layout mode.      |
      | Undo several times, then redo several times.                   | Undo and redo should perform properly.                      |
      | Save and close file.                                           |                                                            |
      | Re-open the file and check.                                    | Vertically stacked states should be saved properly.         |
