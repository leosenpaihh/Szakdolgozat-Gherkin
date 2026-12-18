# Cluster: 184
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 184

# Source: AOOTest-253_1M_Rows_Drag_and_move_data_from_row_column_header_bar.html
    Scenario: AOOTest-253 1M Rows Drag and move data from row column header bar
        Given Launch application and create a sc document.
        Then SC document is created.
        When Move focus to $A$1048570 and input data into cells.
        When Drag and move some rows to the position between row 1048575 and row 1048576.
        When Release mouse.
        Then Verify selected rows are moved to the position correctly.
        When Save the document then re-open it.
        Then Check the data is correct.
        When Use Ctrl+arrow key '-)' to move focus to the end column.
        When Input some data into column ALW to ALY.
        When Drag and move some columns to the position between column AMI and column AMJ then release mouse.
        Then Verify selected columns are moved to the position correctly.
        When Save the document then re-open it.
        Then Check the data is correct.
