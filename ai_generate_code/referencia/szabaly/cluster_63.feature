# Cluster: 63
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 63

# Source: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
    Scenario: AOOTest-714 Extend Cell Delete Contents Selection Formula
        Given New a spreadsheet.
        When Input contents (including normal text, numbers, date, time, formula, etc.) into some cells.
        When Create cell comments for some of the cells mentioned above.
        When Change text and cell properties for some of the cells mentioned above.
        When Insert some objects (drawing object, graphic, chart, etc.) into the sheet.
        When Select a range that covers some input data and some of inserted objects.
        When Delete contents of selected cells.
        When Select 'Formula' and deselect other options, then click OK button.
        When Undo then redo.
        Then Undo and redo should perform properly.

# Source: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html
    Scenario: AOOTest-713 Extend Cell Delete Contents Delete directly Normal contents only
        Given New a spreadsheet.
        When Input contents (including normal texts, numbers, date, time, Boolean value, fraction, etc.) into some cells.
        When Create cell comments for some of the cells mentioned above.
        When Change text and cell properties for some of the cells mentioned above.
        When Select all cells mentioned in step 2.
        When Delete contents of selected cells.
        When Undo, then redo.
        Then Undo and redo should perform properly.
