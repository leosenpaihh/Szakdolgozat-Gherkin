# Cluster: 22
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 22
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-261_Drag_and_move_data_from_row_column_header_bar_-_sheet_is_protected.html
Feature: Drag and Move Data from Row/Column Header Bar in a Protected Sheet

  Background:
    Given the application is launched
    And a SC document is created

  Scenario: Move a single row/column in a protected sheet
    Given I input data into cells
    When I drag and move a row/column to another position
    Then I verify the selected row/column is moved to the position correctly
    And I click Tools -> Protect Document -> Sheet
    Then the Protect Sheet dialog pops up
    When I input the password and click OK
    Then the sheet is protected
    When I drag and move rows/columns to another position
    Then I cannot move cells

  Scenario: Move rows/columns after unprotecting the sheet
    Given I click Tools -> Protect Document -> Sheet
    And I input the password and click OK
    When I uncheck Tools -> Protect Document -> Sheet and input the password and click OK
    Then the sheet is not protected
    When I drag and move rows/columns to another position
    Then the rows/columns are moved correctly

