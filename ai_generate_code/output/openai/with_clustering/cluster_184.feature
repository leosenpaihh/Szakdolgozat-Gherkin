# Cluster: 184
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 184
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-253_1M_Rows_Drag_and_move_data_from_row_column_header_bar.html
Feature: Data Movement in Spreadsheet Application

  Background:
    Given the application is launched and a blank SC document is created

  Scenario: Drag and move rows and columns in a spreadsheet
    When I move focus to row $A$1048570 and input data into cells
    Then the cells should be filled with data
    When I drag and move some rows to the position between row 1048575 and row 1048576
    And I release the mouse
    Then the selected rows should be moved to the position correctly
    When I save the document and then re-open it
    Then the data should be correct
    When I use Ctrl+arrow key '-)' to move focus to the end column
    When I input some data into columns ALW to ALY
    When I drag and move some columns to the position between column AMI and column AMJ and then release the mouse
    Then the selected columns should be moved to the position correctly
    When I save the document and then re-open it
    Then the data should be correct

