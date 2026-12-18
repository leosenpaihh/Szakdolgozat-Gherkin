# Csoport: 84
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html

Feature: Drag and move data from row/column header bar preserving data properties

  Background:
    Given the application is launched
    And a spreadsheet document is created

  Scenario Outline: Drag and move single row or column preserving <property>
    Given input data is entered into cells
    And <property> is applied to the data
    When the row or column with <property> is dragged and moved to another position
    Then the selected row or column is moved to the position correctly
    When Ctrl+Z is pressed or Edit-Undo is clicked
    Then the move row/column is undone successfully
    When Ctrl+Y is pressed or Edit-Redo is clicked
    Then the move row/column is redone successfully

    Examples:
      | property   |
      | comments   |
      | format     |
      | validity   |
      | hyperlinks |
      | formulas   |

  Scenario Outline: Drag and move multiple rows or columns preserving <property>
    Given input data is entered into cells
    And <property> is applied to the data
    When several rows or columns with <property> are dragged and moved to another position
    Then the selected rows or columns are moved to the position correctly
    When Ctrl+Z is pressed or Edit-Undo is clicked
    Then the move rows/columns is undone successfully
    When Ctrl+Y is pressed or Edit-Redo is clicked
    Then the move rows/columns is redone successfully

    Examples:
      | property   |
      | comments   |
      | format     |
      | validity   |
      | hyperlinks |
      | formulas   |
