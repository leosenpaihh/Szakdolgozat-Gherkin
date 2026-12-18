# Cluster: 84
# AI: GEMINI
# Tesztesetek száma: 5

# Source: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
Feature: Drag and move data from row column header bar and maintain comments

Background:
Given the application is launched
And a spreadsheet document is created

Scenario: Drag and move single row or column with comments
Given data is input into cells
And comments are added to a row or column
When I drag and move the row or column to another position
Then the row or column is moved to the new position correctly
When I perform an undo action
Then the move operation is undone successfully
When I perform a redo action
Then the move operation is redone successfully

Scenario: Drag and move multiple rows or columns with comments
Given data is input into cells
And comments are added to multiple rows or columns
When I drag and move the multiple rows or columns to another position
Then the selected rows or columns are moved to the new position correctly
When I perform an undo action
Then the move operation is undone successfully
When I perform a redo action
Then the move operation is redone successfully

# Source: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
Feature: Drag and move data from row or column header bar without losing format

  Background:
    Given I launch the application
    And I create a new SC document
    And I input data into cells
    And I apply formatting to the data

  Scenario: Drag and move a single row or column
    When I drag and move a row or column with formatting to another position
    Then the selected row or column is moved to the new position correctly
    And the format is preserved
    When I press Ctrl+Z
    Then the move operation is undone successfully
    When I press Ctrl+Y
    Then the move operation is redone successfully

  Scenario: Drag and move multiple rows or columns
    When I drag and move several rows or columns with formatting to another position
    Then the selected rows or columns are moved to the new position correctly
    And the format is preserved
    When I press Ctrl+Z
    Then the move operation is undone successfully
    When I press Ctrl+Y
    Then the move operation is redone successfully

# Source: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
Feature: Drag and move data from row column header bar validity not lost

  Background:
    Given I launch the application and create a spreadsheet document
    And I input data into cells
    And I set data validity for cells

  Scenario: Drag and move single row or column with validity cells
    When I drag and move a row or column with validity cells to another position
    Then the selected row or column is moved to the position correctly
    When I undo the move operation
    Then the move operation is undone successfully
    When I redo the move operation
    Then the move operation is redone successfully

  Scenario: Drag and move multiple rows or columns with validity cells
    When I drag and move several rows or columns with validity cells to another position
    Then the selected rows or columns are moved to the position correctly
    When I undo the move operation
    Then the move operation is undone successfully
    When I redo the move operation
    Then the move operation is redone successfully

# Source: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
Feature: Drag and move data from row column header bar - hyperlink not lost

  Background:
    Given the application is launched
    And a new SC document is created
    And some hyperlinks are created in the document

  Scenario: Move a single row or column with hyperlink
    When I drag a row or column with a hyperlink to a new position
    Then the selected row or column is moved to the new position
    And the hyperlink is preserved
    When I press Ctrl+Z
    Then the move row or column action is undone
    When I press Ctrl+Y
    Then the move row or column action is redone

  Scenario: Move multiple rows or columns with hyperlinks
    When I drag multiple rows or columns with hyperlinks to a new position
    Then the selected rows or columns are moved to the new position
    And the hyperlinks are preserved
    When I press Ctrl+Z
    Then the move rows or columns action is undone
    When I press Ctrl+Y
    Then the move rows or columns action is redone

# Source: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html
Feature: Drag and move data from row/column header bar without losing formulas

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I input data into cells
    And I create formulas based on the data
    Then all formulas work correctly

  Scenario: Drag and move a single row or column
    When I drag and move a row or column containing formulas to another position
    Then the selected row or column is moved to the position correctly
    When I perform an undo action
    Then the move operation is undone successfully
    When I perform a redo action
    Then the move operation is redone successfully

  Scenario: Drag and move multiple rows or columns
    When I drag and move several rows or columns containing formulas to another position
    Then the selected rows or columns are moved to the position correctly
    When I perform an undo action
    Then the move operation is undone successfully
    When I perform a redo action
    Then the move operation is redone successfully

