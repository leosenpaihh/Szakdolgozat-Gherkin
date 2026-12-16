# Cluster: 22
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 22

# Source: AOOTest-261_Drag_and_move_data_from_row_column_header_bar_-_sheet_is_protected.html
    Scenario: AOOTest-261 Drag and move data from row column header bar - sheet is protected
        Given Launch application and create a sc document.
        When Input data into cells.
        When Drag and move a row/column to another position.
        When Drag and move several rows/columns to another position.
        When Click Tools-)Protect Document-)Sheet.
        When Input password and click OK.
        When Drag and move rows/columns to another position.
        When Uncheck Tools-)Protect Document-)Sheet and input password and click OK.
        When Drag and move rows/columns to another position.
        Then Rows/columns are moved correctly.
