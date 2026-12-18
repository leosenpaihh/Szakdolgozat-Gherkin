# Cluster: 84
# AI: OPENAI
# Tesztesetek száma: 5

# Source: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
Feature: Drag and Move Data with Comments

  Background: 
    Given the application is launched and an SC document is created

  Scenario: Move a single row/column with comments
    When I input data into cells
    And I select data and click Insert-Comments then input notes
    Then comments are created
    When I drag and move a row/column with comments to another position
    Then the selected row/column is moved to the position correctly
    When I press Ctrl+Z
    Then I can undo the move of the row/column successfully
    When I press Ctrl+Y
    Then I can redo the move of the row/column successfully

  Scenario: Move several rows/columns with comments
    When I drag and move several rows/columns with comments to another position
    Then the selected rows/columns are moved to the position correctly
    When I press Ctrl+Z
    Then I can undo the move of the rows/columns successfully
    When I press Ctrl+Y
    Then I can redo the move of the rows/columns successfully

# Source: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
Feature: Drag and move data from row/column header bar without losing format

  Background:
    Given the application is launched and a new SC document is created

  Scenario: Move a single row/column with format
    When input data into cells
    And apply format to the data
    Then verify all format works correctly
    When drag and move a row/column with the format to another position
    Then verify the selected row/column is moved to the position correctly
    When press Ctrl+Z or click 'Edit - Undo'
    Then undo 'move row/column' successfully
    When press Ctrl+Y or click 'Edit - Redo'
    Then redo 'move row/column' successfully

  Scenario: Move multiple rows/columns with format
    When drag and move several rows/columns with the format to another position
    Then verify the selected rows/columns are moved to the position correctly
    When press Ctrl+Z or click 'Edit - Undo'
    Then undo 'move rows/columns' successfully
    When press Ctrl+Y or click 'Edit - Redo'
    Then redo 'move rows/columns' successfully

# Source: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
Feature: Drag and move data from row/column header bar without losing validity

  Background:
    Given the application is launched and an SC document is created

  Scenario: Move a single row/column with validity cells
    Given input data into cells
    When I click on Data-Validity and create some validity for cells
    And I drag and move a row/column with validity cells to another position
    Then verify the selected row/column is moved to the position correctly
    When I press Ctrl+Z
    Then undo 'move row/column' successfully
    When I press Ctrl+Y
    Then redo 'move row/column' successfully

  Scenario: Move multiple rows/columns with validity cells
    Given input data into cells
    When I click on Data-Validity and create some validity for cells
    And I drag and move several rows/columns with validity cells to another position
    Then verify the selected rows/columns are moved to the position correctly
    When I press Ctrl+Z
    Then undo 'move rows/columns' successfully
    When I press Ctrl+Y
    Then redo 'move rows/columns' successfully

# Source: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
Feature: Drag and move data from row/column header bar without losing hyperlink

  Background:
    Given the application is launched and a SC document is created
    And hyperlinks are created in the document

  Scenario: Drag a single row or column with hyperlink
    When I drag a row or column with hyperlink to another position and release the mouse
    Then the selected row/column should be moved to the new position correctly
    When I press Ctrl+Z or click 'Edit' then 'Undo'
    Then the 'move row/column' should be undone successfully
    When I press Ctrl+Y or click 'Edit' then 'Redo'
    Then the 'move row/column' should be redone successfully

  Scenario: Drag multiple rows or columns with hyperlinks
    When I drag some rows or columns with hyperlinks to another position and release the mouse
    Then the selected rows/columns should be moved to the new position correctly
    When I press Ctrl+Z or click 'Edit' then 'Undo'
    Then the 'move rows/columns' should be undone successfully
    When I press Ctrl+Y or click 'Edit' then 'Redo'
    Then the 'move rows/columns' should be redone successfully

# Source: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html
Feature: Drag and move data from row/column header bar without losing formulas

  Background:
    Given the application is launched
    And a SC document is created

  Scenario: Move a single row/column with formulas
    Given input data into cells
    And create some formulas according to the data
    When I drag and move a row/column with the formulas to another position
    Then the selected row/column is moved to the position correctly
    When I press Ctrl+Z
    Then I can undo 'move row/column' successfully
    When I press Ctrl+Y
    Then I can redo 'move row/column' successfully

  Scenario: Move multiple rows/columns with formulas
    Given input data into cells
    And create some formulas according to the data
    When I drag and move several rows/columns with the formulas to another position
    Then the selected rows/columns are moved to the position correctly
    When I press Ctrl+Z
    Then I can undo 'move rows/columns' successfully
    When I press Ctrl+Y
    Then I can redo 'move rows/columns' successfully

