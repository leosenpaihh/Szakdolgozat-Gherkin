# Csoport: 4
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html

Feature: Table Copy Operations in Text Documents

Background:
  Given a new text document is created

Scenario Outline: Copying table structures between tables
  Given a table is created and formatted with data
  And an additional table is inserted <location>
  When I select <source_type> from the source table and copy it
  And I paste the content into <target_location>
  Then the data is pasted starting from the selected cell
  And data exceeding the target table dimensions are lost
  And the target table does not add columns
  And I perform an Undo/Redo operation which executes successfully

  Examples:
    | location          | source_type | target_location   |
    | outside           | row(s)      | another table     |
    | outside           | column(s)   | another table     |
    | inside a cell     | row(s)      | inner table cell  |
    | inside a cell     | column(s)   | inner table cell  |

Scenario Outline: Copying content within an inner table
  Given a table is created with an inner table containing data
  When I select <source_type> from the inner table and copy it
  And I paste the content into <paste_location>
  Then the paste result should be <result>
  And I perform an Undo/Redo operation which executes successfully

  Examples:
    | source_type | paste_location                            | result                                                                                                       |
    | column(s)   | last cell in another row                  | data is pasted, exceeding columns are lost, inner table adds rows                                            |
    | column(s)   | first cell in the last row                | columns are pasted successfully                                                                              |
    | row(s)      | first cell in another row                 | rows are pasted successfully                                                                                 |
    | row(s)      | first cell in last row                    | rows are pasted successfully                                                                                 |
    | row(s)      | middle cell in the inner table            | data is pasted, exceeding columns are lost, inner table does not add columns                                 |
