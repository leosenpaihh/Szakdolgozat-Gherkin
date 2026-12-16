# Cluster: 4
# AI: OPENAI
# Tesztesetek száma: 6

Feature: Table Copy Operations

  Background:
    Given New a Text Document
    And Create a table, input some data in cells, and format the table

  Scenario Outline: Copy and paste operations in tables
    When Select <selection_type>, copy
    And Insert another table <insert_conditions>, select a cell, paste
    Then The data is pasted from the cell, the data beyond the <data_condition> are lost, and the <table_type> does not add column for them.
    And Undo/Redo, Successfully

  Examples:
    | selection_type        | insert_conditions                                | data_condition          | table_type                  |
    | row(s)                |                                                   | second column           | second table                |
    | column(s)             | make sure the column is less than the first     | second table column     | second table                |
    | column(s)             | in a cell, make sure the column is less than the first | inner table column | inner table                 |
    | column(s)             | in the last cell in another row                  | column                 | inner table                 |
    | row(s)                |                                                   | column                 | another table               |
    | row(s)                | in the first cell in the last row                | column                 | inner table                 |
    | row(s)                | in the middle cell                               | column                 | inner table                 |

  Scenario: Copy rows in inner table
    Given Create a table, create another table in a cell, input some data in inner table, and format the table
    When For inner table, select row(s), copy
    And Put cursor in first cell in another row in the inner table, paste
    Then These rows are pasted successfully
    And Undo/Redo, Successfully
    And Put cursor in first cell in last row in the inner table, paste
    Then These rows are pasted successfully
    And Undo/Redo, Successfully
    And Put cursor in middle cell in the inner table, paste
    Then The data is pasted from the cell, the data beyond the column are lost, the inner table does not add column for them.
    And Undo/Redo, Successfully