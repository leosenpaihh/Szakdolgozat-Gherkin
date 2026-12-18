# Csoport: 84
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html

Feature: Drag and move data from row and column header bar

  Scenario: AOOTest-256 Drag and move data from row and column header bar - Comments not lost
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    And Select data and click Insert-Comments then input notes
    Then Comments are created
    When Drag and move a row or column with Comments to another position
    Then Verify the selected row or column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-Undo')
    Then Undo 'move row or column' successfully
    When Press Ctrl+Y or (Click 'Edit-Redo')
    Then Redo 'move row or column' successfully
    When Drag and move several rows or columns with Comments to another position
    Then Verify the selected rows or columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-Undo')
    Then Undo 'move rows or columns' successfully
    When Press Ctrl+Y or (Click 'Edit-Redo')
    Then Redo 'move rows or columns' successfully

  Scenario: AOOTest-258 Drag and move data from row and column header bar - Format not lost
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    And Apply format to the data
    Then Verify all format works correctly
    When Drag and move a row or column with the format to another position
    Then Verify the selected row or column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-Undo')
    Then Undo 'move row or column' successfully
    When Press Ctrl+Y or (Click 'Edit-Redo')
    Then Redo 'move row or column' successfully
    When Drag and move several rows or columns with the format to another position
    Then Verify the selected rows or columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-Undo')
    Then Undo 'move rows or columns' successfully
    When Press Ctrl+Y or (Click 'Edit-Redo')
    Then Redo 'move rows or columns' successfully

  Scenario: AOOTest-262 Drag and move data from row and column header bar - Validity not lost
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    And Click Data-Validity and create some validity for cells
    Then Verify all validity works correctly
    When Drag and move a row or column with validity cells to another position
    Then Verify the selected row or column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-Undo')
    Then Undo 'move row or column' successfully
    When Press Ctrl+Y or (Click 'Edit-Redo')
    Then Redo 'move row or column' successfully
    When Drag and move several rows or columns with validity cells to another position
    Then Verify the selected rows or columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-Undo')
    Then Undo 'move rows or columns' successfully
    When Press Ctrl+Y or (Click 'Edit-Redo')
    Then Redo 'move rows or columns' successfully

  Scenario: AOOTest-259 Drag and move data from row and column header bar - Hyperlink not lost
    Given Launch application and create a sc document
    Then SC document is created
    When Create some hyperlinks in document
    And Drag a row or column with hyperlink to other position and release mouse
    Then Verify the selected row or column is moved to the new position correctly
    When Press Ctrl+Z or (Click 'Edit-Undo')
    Then Undo 'move row or column' successfully
    When Press Ctrl+Y or (Click 'Edit-Redo')
    Then Redo 'move row or column' successfully
    When Drag some rows or columns with hyperlinks to other position and release mouse
    Then Verify the selected rows or columns are moved to the new position correctly
    When Press Ctrl+Z or (Click 'Edit-Undo')
    Then Undo 'move rows or columns' successfully
    When Press Ctrl+Y or (Click 'Edit-Redo')
    Then Redo 'move rows or columns' successfully

  Scenario: AOOTest-269 AOO4.0 Drag and move data from row and column header bar - Formula not lost
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    And Create some formulas according to the data
    Then Verify all formulas work correctly
    When Drag and move a row or column with the formulas to another position
    Then Verify the selected row or column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-Undo')
    Then Undo 'move row or column' successfully
    When Press Ctrl+Y or (Click 'Edit-Redo')
    Then Redo 'move row or column' successfully
    When Drag and move several rows or columns with the formulas to another position
    Then Verify the selected rows or columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-Undo')
    Then Undo 'move rows or columns' successfully
    When Press Ctrl+Y or (Click 'Edit-Redo')
    Then Redo 'move rows or columns' successfully
