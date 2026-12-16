# Cluster: 2
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 2

# Source: AOOTest-719_Extend_Text__Cell_Properties_Alignment_Indent.html
    Scenario: AOOTest-719 Extend Text  Cell Properties Alignment Indent
        Given New a spreadsheet.
        When Input texts into a cell, then select the cell.
        When Enter Text and Cell Properties dialog then active Alignment tab page.
        When Set horizontal alignment as 'Left'.
        When Change indent value, then click OK button.
        When Repeat steps 3 and 5 several times, try different indent values.
        When Select a cell range which covers the cell mentioned in step 2.
        When Check indent in Text and Cell Properties dialog.
        When Set horizontal alignment as 'Left'.
        When Change indent value, then click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then Applied indents should be saved properly.
