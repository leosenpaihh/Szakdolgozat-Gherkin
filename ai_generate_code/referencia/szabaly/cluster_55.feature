# Cluster: 55
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 55

# Source: AOOTest-254_Drag_and_move_data_from_row_column_header_bar_-_change_tracking_works.html
    Scenario: AOOTest-254 Drag and move data from row column header bar - change tracking works
        Given Launch application and create a sc document.
        When Input data into cells.
        When Check Edit-)Changes-)Record.
        When Drag and move a row/column to another position.
        When Drag and move several rows/columns to another position.
        When Click Edit-)Revisions-)Accept or Reject.
        Then The rows/columns which position changed are listed out.
