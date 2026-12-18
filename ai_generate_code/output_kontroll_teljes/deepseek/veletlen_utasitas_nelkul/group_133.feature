# Csoport: 133
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: AOOTest-705 Nested Table - Copy row to inner table

  Scenario: Copy row to inner table
    Given New a Text Document
    And Create a table, input some data in cells, and format the table
    When Select row(s),copy
    And Insert another table in a cell, select a cell in the inner table ,paste
    Then The data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them.
    When Undo/Redo
    Then Successfully
    And Manual
    And Importance:

Feature: AOOTest-260 Drag and move data from row column header bar - Pivot table not affected

  Scenario: Drag and move data from row column header bar - Pivot table not affected
    Given Launch application and create a sc document.
    Then SC document is created.
    When Input data into cells.
    And Select the data and create Pivot table
    Then Pivot table works correctly.
    When Drag and move several rows/columns to the position inside Pivot table.
    Then Verify the selected rows/columns are moved to the position correctly.
    When Refresh Pivot table.
    Then Pivot table is refreshed and not affected by the rows/columns.
    When Drag and move several rows/columns to the data in step2.
    Then Verify the selected rows/columns are moved to the position correctly.
    When Refresh Pivot table.
    Then Pivot table is refreshed and is updated with new inserted data.
