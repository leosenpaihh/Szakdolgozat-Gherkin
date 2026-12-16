# Cluster: 193
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 193

# Source: AOOTest-276_Extend_Text__Cell_Properties_Alignment_Text_degree.html
    Scenario: AOOTest-276 Extend Text  Cell Properties Alignment Text degree
        Given New a spreadsheet.
        When Input texts into a cell, then select the cell.
        When Enter 'Format Cells' dialog then Alignment tab page.
        When Type some characters into degrees field.
        When Type a whole number that larger than 359 into degrees field.
        When Type a decimal which is between 0 and 359 into degrees field.
        When Type a whole number that is between 0 and 359 into degrees field.
        When Click OK button.
        When Repeat steps 2, 3, 7 and 8 several times, try different values.
        When Select a cell range which covers the cell mentioned in step 2.
        When Check degrees in Text and Cell Properties dialog.
        When Set degrees value, then click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then File should be saved properly.
