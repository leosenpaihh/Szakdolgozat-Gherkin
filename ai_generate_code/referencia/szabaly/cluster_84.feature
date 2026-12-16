# Cluster: 84
# Referencia: szabalyalapu
# Tesztesetek száma: 5

Feature: Cluster 84

# Source: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
    Scenario: AOOTest-256 Drag and move data from row column header bar - Comments not lost
        Given Launch application and create a sc document.
        When Input data into cells.
        When Select data and click Insert-)Comments then input notes.
        When Drag and move a row/column with Comments to another position.
        When Press Ctrl+Z or (Click 'Edit-)Undo')
        When Press Ctrl+Y or (Click 'Edit-)Redo')
        When Drag and move several rows/columns with Comments to another position.
        When Press Ctrl+Z or (Click 'Edit-)Undo')
        When Press Ctrl+Y or (Click 'Edit-)Redo')
        Then Redo 'move rows/columns' successfully.

# Source: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
    Scenario: AOOTest-258 Drag and move data from row column header bar - format not lost
        Given Launch application and create a sc document.
        When Input data into cells.
        When Apply format to the data:
        When Drag and move a row/column with the format to another position.
        When Press Ctrl+Z or (Click 'Edit-)Undo')
        When Press Ctrl+Y or (Click 'Edit-)Redo')
        When Drag and move several rows/columns with the format to another position.
        When Press Ctrl+Z or (Click 'Edit-)Undo')
        When Press Ctrl+Y or (Click 'Edit-)Redo')
        Then Redo 'move rows/columns' successfully.

# Source: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
    Scenario: AOOTest-262 Drag and move data from row column header bar - validity not lost
        Given Launch application and create a sc document.
        When Input data into cells.
        When Click Data-)Validity and create some validity for cells:
        When Drag and move a row/column with validity cells to another position.
        When Press Ctrl+Z or (Click 'Edit-)Undo')
        When Press Ctrl+Y or (Click 'Edit-)Redo')
        When Drag and move several rows/columns with validity cells to another position.
        When Press Ctrl+Z or (Click 'Edit-)Undo')
        When Press Ctrl+Y or (Click 'Edit-)Redo')
        Then Redo 'move rows/columns' successfully.

# Source: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
    Scenario: AOOTest-259 Drag and move data from row column header bar - hyperlink not lost
        Given Launch application and create a sc document.
        When Create some hyperlinks in document:
        When Drag a row or column with hyperlink to other position and release mouse.
        When Press Ctrl+Z or (Click 'Edit-)Undo')
        When Press Ctrl+Y or (Click 'Edit-)Redo')
        When Drag some rows or columns with hyperlinks to other position and release mouse.
        When Press Ctrl+Z or (Click 'Edit-)Undo')
        When Press Ctrl+Y or (Click 'Edit-)Redo')
        Then Redo 'move rows/columns' successfully.

# Source: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html
    Scenario: AOOTest-269 AOO4.0Drag and move data from row column header bar - formula not lost
        Given Launch application and create a sc document.
        When Input data into cells.
        When Create some formulas according to the data.
        When Drag and move a row/column with the formulas to another position.
        When Press Ctrl+Z or (Click 'Edit-)Undo')
        When Press Ctrl+Y or (Click 'Edit-)Redo')
        When Drag and move several rows/columns with the formulas to another position.
        When Press Ctrl+Z or (Click 'Edit-)Undo')
        When Press Ctrl+Y or (Click 'Edit-)Redo')
        Then Redo 'move rows/columns' successfully.
