# Cluster: 184
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 184
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-253_1M_Rows_Drag_and_move_data_from_row_column_header_bar.html
Feature: Drag and move data from row and column header bar

  Scenario: Drag and move rows and columns in an SC document
    Given Launch application and create a sc document
    Then SC document is created
    When Move focus to $A$1048570 and input data into cells
    And Drag and move some rows to the position between row 1048575 and row 1048576
    And Release mouse
    Then Verify selected rows are moved to the position correctly
    When Save the document then re-open it
    Then Check the data is correct
    When Use Ctrl+arrow key '-)' to move focus to the end column
    And Input some data into column ALW to ALY
    And Drag and move some columns to the position between column AMI and column AMJ then release mouse
    Then Verify selected columns are moved to the position correctly
    When Save the document then re-open it
    Then Check the data is correct

