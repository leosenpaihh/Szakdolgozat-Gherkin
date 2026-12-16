# Cluster: 22
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 22
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-261_Drag_and_move_data_from_row_column_header_bar_-_sheet_is_protected.html
Feature: Drag and move data from row column header bar when sheet is protected

  Scenario: Verify drag and move rows and columns with sheet protection
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    And Drag and move a row/column to another position
    Then Verify the selected row/column is moved to the position correctly
    When Drag and move several rows/columns to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Click Tools-Protect Document-Sheet
    Then Protect Sheet dialog pops up
    When Input password and click OK
    Then Sheet is protected
    When Drag and move rows/columns to another position
    Then Can not move cells
    When Uncheck Tools-Protect Document-Sheet and input password and click OK
    Then Sheet is not protected
    When Drag and move rows/columns to another position
    Then Rows/columns are moved correctly

