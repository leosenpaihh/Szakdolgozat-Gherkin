# Cluster: 2
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 2

# Source: AOOTest-719_Extend_Text__Cell_Properties_Alignment_Indent.html
    Scenario: AOOTest-719 Extend Text  Cell Properties Alignment Indent
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input texts into a cell, then select the cell.
        When Enter Text and Cell Properties dialog then active Alignment tab page.
        Then Indent is disable if horizontal alignment is not 'Left'.
        When Set horizontal alignment as 'Left'.
        Then Indent is enable.
        When Change indent value, then click OK button.
        Then Alignment and indent should be applied properly.
        When Repeat steps 3 and 5 several times, try different indent values.
        Then Ditto.
        When Select a cell range which covers the cell mentioned in step 2.
        Then Cells are selected.
        When Check indent in Text and Cell Properties dialog.
        Then Indent is disable, since horizontal alignment is blank.
        When Set horizontal alignment as 'Left'.
        Then Indent is enable.
        When Change indent value, then click OK button.
        Then Alignment and indent should be properly applied to all cells in selected range.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then Applied indents should be saved properly.
