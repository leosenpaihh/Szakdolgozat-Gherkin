# Cluster: 184
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 184
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-253_1M_Rows_Drag_and_move_data_from_row_column_header_bar.html
Feature: Drag and move data from row and column header bars with 1 million rows

  Scenario: Drag and move rows and columns in a large document
    Given the application is launched and a new spreadsheet document is created
    When the focus is moved to A1048570 and data is input into cells
    And rows are dragged and moved to the position between row 1048575 and 1048576
    Then the selected rows are moved to the position correctly
    And the document is saved and re-opened
    And the data remains correct
    When the focus is moved to the end column using Ctrl and right arrow key
    And data is input into columns ALW to ALY
    And columns are dragged and moved to the position between column AMI and column AMJ
    Then the selected columns are moved to the position correctly
    And the document is saved and re-opened
    And the data remains correct

