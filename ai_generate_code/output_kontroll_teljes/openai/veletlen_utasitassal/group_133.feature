# Csoport: 133
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Nested Table Operations

  Background:
    Given the application is launched

  Scenario Outline: Copy row to inner table
    When I create a table and input data in cells
    And I select row(s) and copy
    And I insert another table in a cell
    And I select a cell in the inner table and paste
    Then the data is pasted from the cell
    And the data beyond the inner table column is lost
    And the inner table does not add column for them
    And I perform undo/redo
    Then it is successful

  Examples:
    | Step                                           |
    | New a Text Document                            |
    | Create a table, input some data in cells      |
    | Select row(s), copy                            |
    | Insert another table in a cell                 |
    | Select a cell in the inner table, paste       |
    | Undo/Redo                                     |

Feature: Pivot Table Data Management

  Background:
    Given the application is launched

  Scenario Outline: Drag and move data from row column header bar
    When I create a SC document
    Then the SC document is created
    When I input data into cells
    And I select the data and create Pivot table
    Then the Pivot table works correctly
    When I drag and move several rows/columns to the position inside Pivot table
    Then verify the selected rows/columns are moved to the position correctly
    When I refresh the Pivot table
    Then the Pivot table is refreshed and not affected by the rows/columns
    When I drag and move several rows/columns to the data
    Then verify the selected rows/columns are moved to the position correctly
    When I refresh the Pivot table
    Then the Pivot table is refreshed and is updated with new inserted data

  Examples:
    | Step                                           |
    | Launch application and create a SC document   |
    | Input data into cells                          |
    | Select the data and create Pivot table        |
    | Drag and move several rows/columns            |
    | Refresh Pivot table                            |
    | Drag and move several rows/columns to data    |
    | Refresh Pivot table                            |
