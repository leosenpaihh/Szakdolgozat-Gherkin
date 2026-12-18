# Csoport: 133
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Nested Table and Pivot Table Operations

  Scenario: Copy row to inner table
    Given I create a new text document
    And I create a table, input some data in cells, and format the table
    When I select row(s) and copy them
    And I insert another table in a cell of the existing table
    And I select a cell in the inner table and paste
    Then the data is pasted from the cell
    And the data beyond the inner table column is lost
    And the inner table does not add column for them
    And I undo the last action
    Then the action is successful

  Scenario: Drag and move data in Pivot table
    Given I launch the application and create a SC document
    Then the SC document is created
    When I input data into cells
    And I select the data and create a Pivot table
    Then the Pivot table works correctly
    When I drag and move several rows/columns to the position inside the Pivot table
    Then the selected rows/columns are moved to the position correctly
    When I refresh the Pivot table
    Then the Pivot table is refreshed and not affected by the rows/columns
    When I drag and move several rows/columns to the data
    Then the selected rows/columns are moved to the position correctly
    When I refresh the Pivot table
    Then the Pivot table is refreshed and is updated with new inserted data
