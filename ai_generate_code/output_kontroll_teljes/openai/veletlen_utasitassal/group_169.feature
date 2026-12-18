# Csoport: 169
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Cell Properties and Data Validity

  Background:
    Given the application is launched successfully
    And a new spreadsheet is created

  Scenario Outline: Verify text cell properties for shrink to fit cell size
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                  | expected_result                                      |
      | New a spreadsheet.                                                     | New spreadsheet is created.                         |
      | Input many texts into a cell, so that texts cannot display completely. |                                                        |
      | Enter 'Format Cells' dialog then activate Alignment tab page.          |                                                        |
      | Click on Shrink to fit cell size several times.                        | State of Shrink to fit cell size changes between 'Checked' and 'Unchecked'. |
      | Check on Shrink to fit cell size, then click OK button.                | Texts in selected cell display properly.            |
      | Select a cell range which covers the previously mentioned cell.        | Cells are selected.                                 |
      | Check Shrink to fit cell size in Text and Cell Properties dialog.      | 1. State of Shrink to fit cell size is 'Don't care' if there are more than one state in selected cells. |
      | Click on Shrink to fit cell size several times.                        | State of Shrink to fit cell size changes among 'Checked', 'Unchecked', and 'Don't care'. |
      | Set Shrink to fit cell size as 'Don't care' then click OK button.     | Cells in selected range should keep original state respectively. |
      | Repeat steps 6 and 7, then set Shrink to fit cell size as 'Unchecked' and click OK button. | None cell in selected range is shrank.              |
      | Repeat steps 6 and 7, then set Shrink to fit cell size as 'Checked' and click OK button. | All cells in selected range are shrank.            |
      | Undo several times, then redo several times.                           | Undo and redo should perform properly.              |
      | Save and close file.                                                   |                                                        |
      | Re-open the file and check.                                           | Shrank states should be saved properly.             |

  Scenario: Combine manual input and mouse select data to value field
    When Click 'Data-)Validity...'
    Then 'Validity' dialog pops up
    When Switch 'Criteria' tab, select 'Cell range' from 'Allow' then click 'Shrink' button
    Then Shrink window pops up
    When Directly input legal value into shrink window (eg: "$A.$C$12:$E$15") then click 'Shrink' button
    Then Shrink window closes, switching back to 'Validity' dialog
    When Click 'OK' button in 'Validity' dialog
    Then Document is created successfully
