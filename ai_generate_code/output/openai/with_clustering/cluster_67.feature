# Cluster: 67
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Table Management in AOO

  Background:
    Given Open AOO

  Scenario Outline: Test table can be inserted and checked
    When Insert a table: <initialRows> rows, <initialColumns> columns
    Then table can be inserted successfully
    And table row count is <finalRows>, column count is <finalColumns>
    And Close AOO
    Then Can close AOO successfully

    Examples:
      | initialRows | initialColumns | finalRows | finalColumns |
      | 5           | 4              | 5         | 4            |

  Scenario Outline: Test inserting and deleting rows and columns in a table
    When Insert a table: <initialRows> rows, <initialColumns> columns
    Then table can be inserted successfully
    When Insert <addedRows> rows, and <addedColumns> columns
    Then <addedRows> rows and <addedColumns> columns can be inserted successfully
    And row count change to <intermediateRows>, column count change to <intermediateColumns>
    When Delete <deletedRows> rows and <deletedColumns> columns
    Then can delete row and column successfully
    And row count change to <finalRows>, column count change to <finalColumns>
    And Close AOO
    Then Can close AOO successfully

    Examples:
      | initialRows | initialColumns | addedRows | addedColumns | deletedRows | deletedColumns | intermediateRows | intermediateColumns | finalRows | finalColumns |
      | 5           | 4              | 2         | 4            | 3           | 2              | 7                 | 8                   | 4         | 6            |