# Csoport: 84
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html

Feature: Drag and Move Data from Row/Column Header Bar

  Background:
    Given Launch application and create a sc document
    Then SC document is created
    And Input data into cells

  Scenario Outline: Drag and move data with specific features
    When <action>
    Then <expected_result>
    And Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo '<undo_action>' successfully.
    And Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo '<redo_action>' successfully.

  Examples:
    | action                                            | expected_result                                                     | undo_action         | redo_action        |
    | Select data and click Insert-)Comments then input notes. | Comments are created.                                            | move row/column     | move row/column    |
    | Apply format to the data:                         | Verify all format works correctly.                               | move row/column     | move row/column    |
    | Click Data-)Validity and create some validity for cells: | Verify all validity works correctly.                             | move row/column     | move row/column    |
    | Create some hyperlinks in document:               |                                                                |                     |                    |
    | Drag a row or column with hyperlink to other position and release mouse. | Verify the selected row/column is moved to the new position correctly. | move row/column     | move row/column    |
    | Create some formulas according to the data.      | Verify all formulas work correctly.                              | move row/column     | move row/column    |

  Scenario Outline: Drag and move multiple rows/columns
    When <multiple_action>
    Then <multiple_expected_result>
    And Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo '<multiple_undo_action>' successfully.
    And Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo '<multiple_redo_action>' successfully.

  Examples:
    | multiple_action                                     | multiple_expected_result                                           | multiple_undo_action | multiple_redo_action |
    | Drag and move a row/column with Comments to another position. | Verify the selected rows/columns are moved to the position correctly. | move rows/columns    | move rows/columns    |
    | Drag and move several rows/columns with the format to another position. | Verify the selected rows/columns are moved to the position correctly. | move rows/columns    | move rows/columns    |
    | Drag and move several rows/columns with validity cells to another position. | Verify the selected rows/columns are moved to the position correctly. | move rows/columns    | move rows/columns    |
    | Drag some rows or columns with hyperlinks to other position and release mouse. | Verify the selected rows/columns are moved to the new position correctly. | move rows/columns    | move rows/columns    |
    | Drag and move several rows/columns with the formulas to another position. | Verify the selected rows/columns are moved to the position correctly. | move rows/columns    | move rows/columns    |
