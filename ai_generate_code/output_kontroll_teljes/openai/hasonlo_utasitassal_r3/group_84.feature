# Csoport: 84
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html

Feature: Drag and Move Data from Row/Column Header Bar

  Background:
    Given the application is launched
    And a SC document is created
    And data is input into cells

  Scenario Outline: Drag and move row/column with <feature> not lost
    When <action>
    Then <result>

  Examples:
    | feature       | action                                                               | result                                                          |
    | Comments      | Select data and click Insert-)Comments then input notes             | Comments are created                                           |
    |               | Drag and move a row/column with Comments to another position        | Verify the selected row/column is moved to the position correctly |
    |               | Press Ctrl+Z or (Click 'Edit-)Undo')                                | Undo 'move row/column' successfully                           |
    |               | Press Ctrl+Y or (Click 'Edit-)Redo')                                | Redo 'move row/column' successfully                           |
    |               | Drag and move several rows/columns with Comments to another position | Verify the selected rows/columns are moved to the position correctly |
    |               | Press Ctrl+Z or (Click 'Edit-)Undo')                                | Undo 'move rows/columns' successfully                         |
    |               | Press Ctrl+Y or (Click 'Edit-)Redo')                                | Redo 'move rows/columns' successfully                         |
    
    | feature       | action                                                               | result                                                          |
    | Format        | Apply format to the data                                             | Verify all format works correctly                              |
    |               | Drag and move a row/column with the format to another position     | Verify the selected row/column is moved to the position correctly |
    |               | Press Ctrl+Z or (Click 'Edit-)Undo')                                | Undo 'move row/column' successfully                           |
    |               | Press Ctrl+Y or (Click 'Edit-)Redo')                                | Redo 'move row/column' successfully                           |
    |               | Drag and move several rows/columns with the format to another position | Verify the selected rows/columns are moved to the position correctly |
    |               | Press Ctrl+Z or (Click 'Edit-)Undo')                                | Undo 'move rows/columns' successfully                         |
    |               | Press Ctrl+Y or (Click 'Edit-)Redo')                                | Redo 'move rows/columns' successfully                         |

    | feature       | action                                                               | result                                                          |
    | Validity      | Click Data-)Validity and create some validity for cells             | Verify all validity works correctly                             |
    |               | Drag and move a row/column with validity cells to another position   | Verify the selected row/column is moved to the position correctly |
    |               | Press Ctrl+Z or (Click 'Edit-)Undo')                                | Undo 'move row/column' successfully                           |
    |               | Press Ctrl+Y or (Click 'Edit-)Redo')                                | Redo 'move row/column' successfully                           |
    |               | Drag and move several rows/columns with validity cells to another position | Verify the selected rows/columns are moved to the position correctly |
    |               | Press Ctrl+Z or (Click 'Edit-)Undo')                                | Undo 'move rows/columns' successfully                         |
    |               | Press Ctrl+Y or (Click 'Edit-)Redo')                                | Redo 'move rows/columns' successfully                         |

    | feature       | action                                                               | result                                                          |
    | Hyperlink     | Create some hyperlinks in document                                   |                                                              |
    |               | Drag a row or column with hyperlink to other position and release mouse | Verify the selected row/column is moved to the new position correctly |
    |               | Press Ctrl+Z or (Click 'Edit-)Undo')                                | Undo 'move row/column' successfully                           |
    |               | Press Ctrl+Y or (Click 'Edit-)Redo')                                | Redo 'move row/column' successfully                           |
    |               | Drag some rows or columns with hyperlinks to other position and release mouse | Verify the selected rows/columns are moved to the new position correctly |
    |               | Press Ctrl+Z or (Click 'Edit-)Undo')                                | Undo 'move rows/columns' successfully                         |
    |               | Press Ctrl+Y or (Click 'Edit-)Redo')                                | Redo 'move rows/columns' successfully                         |

    | feature       | action                                                               | result                                                          |
    | Formula       | Create some formulas according to the data                           | Verify all formulas work correctly                              |
    |               | Drag and move a row/column with the formulas to another position     | Verify the selected row/column is moved to the position correctly |
    |               | Press Ctrl+Z or (Click 'Edit-)Undo')                                | Undo 'move row/column' successfully                           |
    |               | Press Ctrl+Y or (Click 'Edit-)Redo')                                | Redo 'move row/column' successfully                           |
    |               | Drag and move several rows/columns with the formulas to another position | Verify the selected rows/columns are moved to the position correctly |
    |               | Press Ctrl+Z or (Click 'Edit-)Undo')                                | Undo 'move rows/columns' successfully                         |
    |               | Press Ctrl+Y or (Click 'Edit-)Redo')                                | Redo 'move rows/columns' successfully                         |
