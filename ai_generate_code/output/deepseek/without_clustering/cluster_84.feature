# Cluster: 84
# AI: DEEPSEEK
# Tesztesetek száma: 5

# Source: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
Feature: Drag and move data from row/column header bar - Comments not lost

Scenario: Drag and move a row or column with comments and undo/redo
  Given the application is launched and a sc document is created
  When data is input into cells
  And the data is selected and Insert->Comments is clicked and notes are input
  Then comments are created
  When a row or column with comments is dragged and moved to another position
  Then the selected row or column is moved to the position correctly
  When Ctrl+Z is pressed or Edit->Undo is clicked
  Then the move row/column is undone successfully
  When Ctrl+Y is pressed or Edit->Redo is clicked
  Then the move row/column is redone successfully

Scenario: Drag and move several rows or columns with comments and undo/redo
  Given the application is launched and a sc document is created
  When data is input into cells
  And the data is selected and Insert->Comments is clicked and notes are input
  Then comments are created
  When several rows or columns with comments are dragged and moved to another position
  Then the selected rows or columns are moved to the position correctly
  When Ctrl+Z is pressed or Edit->Undo is clicked
  Then the move rows/columns is undone successfully
  When Ctrl+Y is pressed or Edit->Redo is clicked
  Then the move rows/columns is redone successfully

# Source: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
Feature: Drag and move data from row column header bar - format not lost

  Scenario: Drag and move a single row or column with format and undo redo
    Given Launch application and create a sc document.
    And Input data into cells.
    And Apply format to the data.
    When Drag and move a row/column with the format to another position.
    Then Verify the selected row/column is moved to the position correctly.
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move row/column' successfully.
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move row/column' successfully.

  Scenario: Drag and move several rows or columns with format and undo redo
    Given Launch application and create a sc document.
    And Input data into cells.
    And Apply format to the data.
    When Drag and move several rows/columns with the format to another position.
    Then Verify the selected rows/columns are moved to the position correctly.
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move rows/columns' successfully.
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move rows/columns' successfully.

# Source: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
Feature: Drag and move data from row column header bar - validity not lost

Scenario: Drag and move row or column with validity cells and undo redo
  Given Launch application and create a sc document
  Then SC document is created
  When Input data into cells
  And Click Data->Validity and create some validity for cells
  Then Verify all validity works correctly
  When Drag and move a row/column with validity cells to another position
  Then Verify the selected row/column is moved to the position correctly
  When Press Ctrl+Z or (Click 'Edit->Undo')
  Then Undo 'move row/column' successfully
  When Press Ctrl+Y or (Click 'Edit->Redo')
  Then Redo 'move row/column' successfully
  When Drag and move several rows/columns with validity cells to another position
  Then Verify the selected rows/columns are moved to the position correctly
  When Press Ctrl+Z or (Click 'Edit->Undo')
  Then Undo 'move rows/columns' successfully
  When Press Ctrl+Y or (Click 'Edit->Redo')
  Then Redo 'move rows/columns' successfully

# Source: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
Feature: Drag and move data from row column header bar - hyperlink not lost

Scenario: Drag and move a single row or column with hyperlink
  Given Launch application and create a sc document
  Then SC document is created
  When Create some hyperlinks in document
  And Drag a row or column with hyperlink to other position and release mouse
  Then Verify the selected row or column is moved to the new position correctly
  When Press Ctrl+Z or Click Edit-Undo
  Then Undo move row/column successfully
  When Press Ctrl+Y or Click Edit-Redo
  Then Redo move row/column successfully

Scenario: Drag and move multiple rows or columns with hyperlinks
  Given Launch application and create a sc document
  Then SC document is created
  When Create some hyperlinks in document
  And Drag some rows or columns with hyperlinks to other position and release mouse
  Then Verify the selected rows or columns are moved to the new position correctly
  When Press Ctrl+Z or Click Edit-Undo
  Then Undo move rows/columns successfully
  When Press Ctrl+Y or Click Edit-Redo
  Then Redo move rows/columns successfully

# Source: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html
Feature: Drag and move data from row/column header bar - formula not lost

  Scenario: Drag and move row/column with formulas and verify undo/redo
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    And Create some formulas according to the data
    Then Verify all formulas work correctly
    When Drag and move a row/column with the formulas to another position
    Then Verify the selected row/column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit->Undo')
    Then Undo 'move row/column' successfully
    When Press Ctrl+Y or (Click 'Edit->Redo')
    Then Redo 'move row/column' successfully
    When Drag and move several rows/columns with the formulas to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit->Undo')
    Then Undo 'move rows/columns' successfully
    When Press Ctrl+Y or (Click 'Edit->Redo')
    Then Redo 'move rows/columns' successfully

