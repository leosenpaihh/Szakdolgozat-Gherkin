# Cluster: 58
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 58

# Source: AOOTest-717_Extend_Fill_Fill_series_AutoFill_Down_Single_column.html
    Scenario: AOOTest-717 Extend Fill Fill series AutoFill Down Single column
        Given New a spreadsheet.
        When Select one cell, then choose 'Edit -) Fill'.
        When Select some cells in one row, then choose 'Edit -) Fill -) Sequence...'.
        When 1. Set fill direction as Down.
        When Repeat steps 3 and 4 several times, try different start value (numbers, dates, times).
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file.
        Then Filled contents should be saved properly.
