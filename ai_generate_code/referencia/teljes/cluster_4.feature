# Cluster: 4
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 6

Feature: Cluster 4

# Source: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
    Scenario: AOOTest-705 Nested Table - Copy row to inner table
        Given New a Text Document
        When Create a table, input some data in cells, and format the table
        When Select row(s),copy
        When Insert another table in a cell, select a cell in the inner table ,paste
        Then The data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them.
        When Undo/Redo
        Then Successfully

# Source: AOOTest-691_Copy_column_to_another_table.html
    Scenario: AOOTest-691 Copy column to another table
        Given New a Text Docuemnt
        When Create a table, input some data in cells, and format the table
        When Select column(s),copy
        When Insert another table,make sure the column is less than the first, select a cell ,paste
        Then The data is pasted from the cell, the data beyond the second table column are lost, and the second table does not add column for them.
        When Undo/Redo
        Then Successfully

# Source: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
    Scenario: AOOTest-703 Nested Table - Copy column to inner table
        Given New a Text Document
        When Create a table, input some data in cells, and format the table
        When Select column(s),copy
        When Insert another table in a cell, make sure the column is less than the first, select a cell in inner table ,paste
        Then The data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them.
        When Undo/Redo
        Then Successfully

# Source: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
    Scenario: AOOTest-704 Nested Table - Copy column to other column
        Given New a Text Document
        When Create a table, create another table in a cell, input some data in inner table, and format the table
        When Select column(s) in inner table, copy
        When For inner table, put cursor in the last cell in another row, paste
        Then The data is pasted from the cell, the data beyond the column are lost, and the inner table does not add column for them. The table add rows for copied data
        When Undo/Redo
        Then Successfully
        When For inner table, put cursor in the first cell in the last row, paste
        Then These columns are pasted successfully
        When Undo/Redo
        Then Successfully

# Source: AOOTest-692_Copy_row_to_another_table.html
    Scenario: AOOTest-692 Copy row to another table
        Given New a Text Document
        When Create a table, input some data in cells, and format the table
        When Select row(s),copy
        When Insert another table, make sure the column is less than the first, select a cell ,paste
        Then The data is pasted from the cell, the data beyond the second column are lost, and the table does not add column for them.
        When Undo/Redo
        Then Successfully

# Source: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
    Scenario: AOOTest-706 Nested Table - Copy row to other row
        Given New a Text Document
        When Create a table, create another table in a cell,input some data in inner table, and format the table
        When For inner table, select row(s),copy
        When Put cursor in first cell in another row in the inner table ,paste
        Then These rows are pasted successfully
        When Undo/Redo
        Then Successfully
        When Put cursor in first cell in last row in the inner table ,paste
        Then These rows are pasted successfully
        When Undo/Redo
        Then Successfully
        When Put cursor in middle cell in the inner table, paste
        Then The data is pasted from the cell, the data beyond the column are lost, the inner table does not add column for them.
        When Undo/Redo
        Then Successfully
