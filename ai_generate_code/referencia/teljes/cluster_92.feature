# Cluster: 92
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 92

# Source: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
    Scenario: AOOTest-255 Drag and move data from row column header bar - chart updated correctly
        Given Launch application and create a sc document.
        Then SC document is created.
        When Input data into cells.
        When Select the data and create a chart.
        Then Chart is created correctly.
        When Drag and move some rows/columns into the data range.
        Then Verify the selected rows/columns are moved to the position correctly.
        When Drag and move some rows/columns in the data range to another position inside the data range.
        Then Verify the selected rows/columns are moved to the position correctly.
        When Drag and move some rows/columns in the data range to another position outside the data range.
        Then Verify the selected rows/columns are moved to the position correctly.

# Source: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
    Scenario: AOOTest-257 Drag and move data from row column header bar - conditional formatting not lost
        Given Launch application and create a sc document.
        Then SC document is created.
        When Input data into cells.
        When Click Layout-)Style List and create some styles.
        Then Verify all customize styles are created.
        When Select the data in step2 and click Layout-)Cell Formatting Conditions and apply different styles according to different conditions.
        Then Verify conditional formatting work correctly.
        When Drag and move several rows/columns with the format to the position inside the range which is applied the conditional formatting.
        Then Verify the selected rows/columns are moved to the position correctly.
        When Drag and move several rows/columns with the format to the position outside the range which is applied the conditional formatting.
        Then Verify the selected rows/columns are moved to the position correctly.

# Source: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html
    Scenario: AOOTest-260 Drag and move data from row column header bar - Pivot table not affected
        Given Launch application and create a sc document.
        Then SC document is created.
        When Input data into cells.
        When Select the data and create Pivot table
        Then Pivot table works correctly.
        When Drag and move several rows/columns to the position inside Pivot table.
        Then Verify the selected rows/columns are moved to the position correctly.
        When Refresh Pivot table.
        Then Pivot table is refreshed and not affected by the rows/columns.
        When Drag and move several rows/columns to the data in step2.
        Then Verify the selected rows/columns are moved to the position correctly.
        When Refresh Pivot table.
        Then Pivot table is refreshed and is updated with new inserted data.
