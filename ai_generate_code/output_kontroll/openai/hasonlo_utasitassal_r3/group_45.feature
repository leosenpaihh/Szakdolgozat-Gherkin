# Csoport: 45
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html

Feature: Text Cell Properties Modification

  Background:
    Given New a spreadsheet.

  Scenario Outline: Verify text cell properties can be applied/modified
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                           | expected_result                                                            |
      | Input texts into a cell, then select the cell.                                                                  |                                                                          |
      | Enter 'Format Cells' dialog then active Alignment tab page.                                                      |                                                                          |
      | Select an option of reference edge, then click OK button.                                                       | Specific option should be applied.                                       |
      | Change text degrees (via sidebar, or dialog).                                                                   | Texts should be rotated properly.                                       |
      | Repeat step 5 several times.                                                                                   | Ditto.                                                                  |
      | Repeat steps 2 to 6 several times, try different reference edge options.                                        | Ditto.                                                                  |
      | Select a cell range which covers the cell mentioned in step 2.                                                  | Cells are selected.                                                     |
      | Check degrees in Text and Cell Properties dialog.                                                                | None option is selected if there are more than one reference edge options in selected range. |
      | Select an option of reference edge, then click OK button.                                                       | Specific option should be applied.                                       |
      | Undo several times, then redo several times.                                                                    | Undo and redo should perform properly.                                   |
      | Save and close file.                                                                                             |                                                                          |
      | Re-open the file and check.                                                                                     | File should be saved properly.                                          |

  Scenario Outline: Verify text cell effects can be applied/modified
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                           | expected_result                                                            |
      | Input data into a cell, then select the cell.                                                                  |                                                                          |
      | Enter 'Format Cells' dialog then active Font Effects tab page.                                                 |                                                                          |
      | Select an option from strikethrough list, then click OK button.                                               | Preview in preview field should update, and after click OK button strikethrough is applied properly. |
      | Repeat steps 3 and 4 several times, try different strikethroughs.                                             | Ditto.                                                                  |
      | Select a cell range which covers the cell mentioned in step 2.                                                  | Cells are selected.                                                     |
      | Check strikethrough in Text and Cell Properties dialog.                                                         | Strikethrough is blank if there are more than one strikethroughs in selected range.              |
      | Select a strikethrough, then click OK button.                                                                   | Preview in preview field should update, and after click OK button, strikethrough is applied to all selected cells. |
      | Undo several times, then redo several times.                                                                    | Undo and redo should perform properly.                                   |
      | Save and close file.                                                                                             |                                                                          |
      | Re-open the file and check.                                                                                     | Applied strikethrough should be saved properly.                         |

  Scenario Outline: Verify horizontal alignment can be applied/modified
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                           | expected_result                                                            |
      | Input texts into a cell, then select the cell.                                                                  |                                                                          |
      | Enter Text and Cell Properties dialog then active Alignment tab page.                                            |                                                                          |
      | Select an option from Horizontal list, then click OK button.                                                   | Contents in cell are horizontally aligned.                               |
      | Repeat steps 3 and 4 several times, try different horizontal options.                                            | Ditto.                                                                  |
      | Select a cell range which covers the cell mentioned in step 2.                                                  | Cells are selected.                                                     |
      | Check horizontal alignment in Text and Cell Properties dialog.                                                  | Horizontal alignment is blank if there are more than one horizontal alignments in selected range. |
      | Select an option from Horizontal list, then click OK button.                                                   | Contents in all cells in selected range are horizontally aligned.       |
      | Undo several times, then redo several times.                                                                    | Undo and redo should perform properly.                                   |
      | Save and close file.                                                                                             |                                                                          |
      | Re-open the file and check.                                                                                     | Applied horizontal alignments should be saved properly.                 |

  Scenario Outline: Verify text direction can be applied/modified
    Given AOO is installed under certain locale.
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                           | expected_result                                                            |
      | Check on 'Enable for complex texts layout(CTL)' in 'Tools-) Options-)  Language Settings -) Languages' to show CTL font properties in Text and Cell Properties dialog. |
      | Input texts into a cell, then select the cell.                                                                  |                                                                          |
      | Enter Text and Cell Properties dialog then active Alignment tab page.                                            |                                                                          |
      | Select an option from Text direction list, then click OK button.                                               | Specific text direction should be applied properly.                     |
      | Repeat steps 2 to 4 several times, try different options.                                                      | Ditto.                                                                  |
      | Select a cell range which covers the cell mentioned in step 2.                                                  | Cells are selected.                                                     |
      | Check Text direction in Text and Cell Properties dialog.                                                         | Text direction is blank if there are more than one direction options in selected range. |
      | Select an option from Text direction, then click OK button.                                                     | Specific text direction should be applied properly to contents in all selected cells.             |
      | Undo several times, then redo several times.                                                                    | Undo and redo should perform properly.                                   |
      | Save and close file.                                                                                             |                                                                          |
      | Re-open the file and check.                                                                                     | File should be saved properly.                                          |
