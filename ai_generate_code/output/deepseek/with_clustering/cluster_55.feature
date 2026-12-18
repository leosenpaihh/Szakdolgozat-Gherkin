# Cluster: 55
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 55
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-254_Drag_and_move_data_from_row_column_header_bar_-_change_tracking_works.html
Feature: Drag and move data from row and column header bar with change tracking

  Scenario: Drag and move rows and columns with change tracking enabled
    Given Launch application and create a SC document
    Then SC document is created
    When Input data into cells
    And Check Edit->Changes->Record
    Then Change Tracking enables
    When Drag and move a row/column to another position
    Then Verify the selected row/column is moved to the position correctly
    When Drag and move several rows/columns to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Click Edit->Revisions->Accept or Reject
    Then The rows/columns which position changed are listed out

