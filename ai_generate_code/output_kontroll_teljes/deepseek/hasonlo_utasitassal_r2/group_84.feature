# Csoport: 84
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html

Feature: Drag and move data from row/column header bar preserving data properties

  Background:
    Given Launch application and create a sc document
    And SC document is created

  Scenario Outline: Drag and move single row or column with <property> to another position
    Given Input data into cells
    And <setup_property>
    When Drag and move a row/column with <property> to another position
    Then Verify the selected row/column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit->Undo')
    Then Undo 'move row/column' successfully
    When Press Ctrl+Y or (Click 'Edit->Redo')
    Then Redo 'move row/column' successfully

    Examples:
      | property  | setup_property                                                   |
      | Comments  | Select data and click Insert->Comments then input notes          |
      | format    | Apply format to the data                                         |
      | validity  | Click Data->Validity and create some validity for cells          |
      | hyperlink | Create some hyperlinks in document                               |
      | formulas  | Create some formulas according to the data                       |

  Scenario Outline: Drag and move multiple rows or columns with <property> to another position
    Given Input data into cells
    And <setup_property>
    When Drag and move several rows/columns with <property> to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit->Undo')
    Then Undo 'move rows/columns' successfully
    When Press Ctrl+Y or (Click 'Edit->Redo')
    Then Redo 'move rows/columns' successfully

    Examples:
      | property  | setup_property                                                   |
      | Comments  | Select data and click Insert->Comments then input notes          |
      | format    | Apply format to the data                                         |
      | validity  | Click Data->Validity and create some validity for cells          |
      | hyperlink | Create some hyperlinks in document                               |
      | formulas  | Create some formulas according to the data                       |
