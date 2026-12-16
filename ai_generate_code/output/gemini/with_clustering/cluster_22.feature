# Cluster: 22
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 22
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-261_Drag_and_move_data_from_row_column_header_bar_-_sheet_is_protected.html
Feature: Drag and move data from row/column header bar when sheet is protected

Background:
Given the application is launched
And a spreadsheet document is created
And data is input into cells

Scenario: Drag and move rows and columns in an unprotected sheet
When I drag and move a row to another position
Then the selected row is moved to the position correctly
When I drag and move several rows to another position
Then the selected rows are moved to the position correctly
When I drag and move a column to another position
Then the selected column is moved to the position correctly
When I drag and move several columns to another position
Then the selected columns are moved to the position correctly

Scenario: Cannot move rows and columns in a protected sheet
Given I click Tools then Protect Document then Sheet
Then the Protect Sheet dialog pops up
When I input a password and click OK
Then the sheet is protected
When I drag and move rows or columns to another position
Then I cannot move the cells

Scenario: Restore ability to move rows and columns after unprotecting sheet
Given the sheet is protected
When I uncheck Tools then Protect Document then Sheet
And I input the password and click OK
Then the sheet is not protected
When I drag and move rows or columns to another position
Then the rows or columns are moved correctly

