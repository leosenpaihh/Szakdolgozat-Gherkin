# Cluster: 22
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 22

# Source: AOOTest-261_Drag_and_move_data_from_row_column_header_bar_-_sheet_is_protected.html
    Scenario: AOOTest-261 Drag and move data from row column header bar - sheet is protected
        Given Launch application and create a sc document.
        Then SC document is created.
        When Input data into cells.
        When Drag and move a row/column to another position.
        Then Verify the selected row/column is moved to the position correctly.
        When Drag and move several rows/columns to another position.
        Then Verify the selected rows/columns are moved to the position correctly.
        When Click Tools-)Protect Document-)Sheet.
        Then Protect Sheet dialog pops up.
        When Input password and click OK.
        Then Sheet is protected.
        When Drag and move rows/columns to another position.
        Then Can not move cells
        When Uncheck Tools-)Protect Document-)Sheet and input password and click OK.
        Then Sheet is not protected.
        When Drag and move rows/columns to another position.
        Then Rows/columns are moved correctly.
