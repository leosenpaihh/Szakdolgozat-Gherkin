# Cluster: 18
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 18

# Source: AOOTest-277_Extend_Text__Cell_Properties_Borders_Spacing_to_content_Not_synchronize.html
    Scenario: AOOTest-277 Extend Text  Cell Properties Borders Spacing to content Not synchronize
        Given New a spreadsheet.
        When Input texts into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Borders tab page.
        When Check off Synchronize check box, then change value of spacing to content:
        When Click OK button.
        When Repeat steps 3 to 5 several times, try different values.
        When Select a cell range which covers the cell mentioned in step 2.
        When Check values of spacing to content in Text and Cell Properties dialog.
        When Set values of spacing to content, then click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then Applied values should be saved properly.
