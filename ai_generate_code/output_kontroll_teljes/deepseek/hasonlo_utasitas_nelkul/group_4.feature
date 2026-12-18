# Csoport: 4
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html

Feature: Table Copy and Paste Operations

Scenario: AOOTest-705 Nested Table - Copy row to inner table
  Given a new Text Document is created
  And a table is created with data in cells and formatted
  When row(s) are selected and copied
  And another table is inserted in a cell
  And a cell in the inner table is selected and paste is performed
  Then the data is pasted from the cell
  And the data beyond the inner table column are lost
  And the inner table does not add column for them
  When undo and redo are performed
  Then the operation succeeds

Scenario: AOOTest-691 Copy column to another table
  Given a new Text Document is created
  And a table is created with data in cells and formatted
  When column(s) are selected and copied
  And another table is inserted with fewer columns than the first
  And a cell is selected and paste is performed
  Then the data is pasted from the cell
  And the data beyond the second table column are lost
  And the second table does not add column for them
  When undo and redo are performed
  Then the operation succeeds

Scenario: AOOTest-703 Nested Table - Copy column to inner table
  Given a new Text Document is created
  And a table is created with data in cells and formatted
  When column(s) are selected and copied
  And another table is inserted in a cell with fewer columns than the first
  And a cell in the inner table is selected and paste is performed
  Then the data is pasted from the cell
  And the data beyond the inner table column are lost
  And the inner table does not add column for them
  When undo and redo are performed
  Then the operation succeeds

Scenario: AOOTest-704 Nested Table - Copy column to other column
  Given a new Text Document is created
  And a table is created with another table in a cell with data in the inner table and formatted
  When column(s) in the inner table are selected and copied
  And the cursor is placed in the last cell in another row of the inner table and paste is performed
  Then the data is pasted from the cell
  And the data beyond the column are lost
  And the inner table does not add column for them
  And the table adds rows for copied data
  When undo and redo are performed
  Then the operation succeeds
  When the cursor is placed in the first cell in the last row of the inner table and paste is performed
  Then the columns are pasted successfully
  When undo and redo are performed
  Then the operation succeeds

Scenario: AOOTest-692 Copy row to another table
  Given a new Text Document is created
  And a table is created with data in cells and formatted
  When row(s) are selected and copied
  And another table is inserted with fewer columns than the first
  And a cell is selected and paste is performed
  Then the data is pasted from the cell
  And the data beyond the second column are lost
  And the table does not add column for them
  When undo and redo are performed
  Then the operation succeeds

Scenario: AOOTest-706 Nested Table - Copy row to other row
  Given a new Text Document is created
  And a table is created with another table in a cell with data in the inner table and formatted
  When row(s) in the inner table are selected and copied
  And the cursor is placed in the first cell in another row of the inner table and paste is performed
  Then the rows are pasted successfully
  When undo and redo are performed
  Then the operation succeeds
  When the cursor is placed in the first cell in the last row of the inner table and paste is performed
  Then the rows are pasted successfully
  When undo and redo are performed
  Then the operation succeeds
  When the cursor is placed in the middle cell of the inner table and paste is performed
  Then the data is pasted from the cell
  And the data beyond the column are lost
  And the inner table does not add column for them
  When undo and redo are performed
  Then the operation succeeds
