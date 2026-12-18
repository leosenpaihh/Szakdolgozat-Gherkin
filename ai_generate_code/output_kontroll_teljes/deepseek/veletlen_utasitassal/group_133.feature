# Csoport: 133
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Spreadsheet table operations

  Scenario: Copy a row to an inner table
    Given a new text document is created
    And a table is created with data in cells and formatted
    When a row is selected and copied
    And another table is inserted in a cell
    And a cell in the inner table is selected
    And the copied row is pasted
    Then the data is pasted from the cell
    And the data beyond the inner table column are lost
    And the inner table does not add a column for them
    When undo and redo are performed
    Then the operations succeed

  Scenario: Drag and move data from row and column header bar does not affect pivot table
    Given the application is launched and a sc document is created
    And data is input into cells
    When the data is selected and a pivot table is created
    Then the pivot table works correctly
    When several rows and columns are dragged and moved to a position inside the pivot table
    Then the selected rows and columns are moved to the position correctly
    When the pivot table is refreshed
    Then the pivot table is refreshed and not affected by the rows and columns
    When several rows and columns are dragged and moved to the data in step 2
    Then the selected rows and columns are moved to the position correctly
    When the pivot table is refreshed
    Then the pivot table is refreshed and updated with the new inserted data
