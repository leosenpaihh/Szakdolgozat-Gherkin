# Cluster: 63
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 63

# Source: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
    Scenario: AOOTest-714 Extend Cell Delete Contents Selection Formula
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input contents (including normal text, numbers, date, time, formula, etc.) into some cells.
        Then Contents should be input properly.
        When Create cell comments for some of the cells mentioned above.
        Then Cell comments should be created properly.
        When Change text and cell properties for some of the cells mentioned above.
        Then Properties should be changed properly.
        When Insert some objects (drawing object, graphic, chart, etc.) into the sheet.
        Then Objects should be inserted.
        When Select a range that covers some input data and some of inserted objects.
        When Delete contents of selected cells.
        Then Delete Contents dialog opens.
        When Select 'Formula' and deselect other options, then click OK button.
        Then Only formulas in selected range are deleted, others should be kept. Contents and objects out of selected range should not be impacted.
        When Undo then redo.
        Then Undo and redo should perform properly.

# Source: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html
    Scenario: AOOTest-713 Extend Cell Delete Contents Delete directly Normal contents only
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input contents (including normal texts, numbers, date, time, Boolean value, fraction, etc.) into some cells.
        Then Contents should be input properly.
        When Create cell comments for some of the cells mentioned above.
        Then Cell comments should be created properly.
        When Change text and cell properties for some of the cells mentioned above.
        Then Properties should be changed properly.
        When Select all cells mentioned in step 2.
        Then Cells are selected.
        When Delete contents of selected cells.
        Then Contents in selected cells should be deleted, cell comments and properties should be kept.
        When Undo, then redo.
        Then Undo and redo should perform properly.
