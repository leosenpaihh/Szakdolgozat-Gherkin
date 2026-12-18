# Cluster: 58
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 58

# Source: AOOTest-717_Extend_Fill_Fill_series_AutoFill_Down_Single_column.html
    Scenario: AOOTest-717 Extend Fill Fill series AutoFill Down Single column
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Select one cell, then choose 'Edit -) Fill'.
        Then Sequence... menu item should be disabled.
        When Select some cells in one row, then choose 'Edit -) Fill -) Sequence...'.
        Then Fill Series dialog opens, fill direction Up and Down should be disable.
        When 1. Set fill direction as Down.
        Then Selected cells should be filled properly:
        When Repeat steps 3 and 4 several times, try different start value (numbers, dates, times).
        Then Ditto.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file.
        Then Filled contents should be saved properly.
