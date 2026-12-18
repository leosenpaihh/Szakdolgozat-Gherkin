# Csoport: 84
# Feltetel: hasonlo_utasitas_nelkul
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

  Scenario: Moving comments not lost
    When Select data and click Insert-)Comments then input notes
    Then Comments are created
    When Drag and move a row/column with Comments to another position
    Then Verify the selected row/column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move row/column' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move row/column' successfully
    When Drag and move several rows/columns with Comments to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move rows/columns' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move rows/columns' successfully

  Scenario: Moving format not lost
    When Apply format to the data
    Then Verify all format works correctly
    When Drag and move a row/column with the format to another position
    Then Verify the selected row/column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move row/column' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move row/column' successfully
    When Drag and move several rows/columns with the format to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move rows/columns' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move rows/columns' successfully
  
  Scenario: Moving validity not lost
    When Click Data-)Validity and create some validity for cells
    Then Verify all validity works correctly
    When Drag and move a row/column with validity cells to another position
    Then Verify the selected row/column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move row/column' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move row/column' successfully
    When Drag and move several rows/columns with validity cells to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move rows/columns' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move rows/columns' successfully
  
  Scenario: Moving hyperlink not lost
    When Create some hyperlinks in document
    Then 
    When Drag a row or column with hyperlink to other position and release mouse
    Then Verify the selected row/column is moved to the new position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move row/column' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move row/column' successfully
    When Drag some rows or columns with hyperlinks to other position and release mouse
    Then Verify the selected rows/columns are moved to the new position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move rows/columns' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move rows/columns' successfully

  Scenario: Moving formulas not lost
    When Create some formulas according to the data
    Then Verify all formulas work correctly
    When Drag and move a row/column with the formulas to another position
    Then Verify the selected row/column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move row/column' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move row/column' successfully
    When Drag and move several rows/columns with the formulas to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move rows/columns' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move rows/columns' successfully
