# Cluster: 45
# Referencia: szabalyalapu
# Tesztesetek száma: 4

Feature: Cluster 45

# Source: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
    Scenario: AOOTest-274 Extend Text  Cell Properties Alignment Reference edge
        Given New a spreadsheet.
        When Input texts into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Alignment tab page.
        When Select an option of reference edge, then click OK button.
        When Change text degrees (via sidebar, or dialog).
        When Repeat step 5 several times.
        When Repeat steps 2 to 6 several times, try different reference edge options.
        When Select a cell range which covers the cell mentioned in step 2.
        When Check degrees in Text and Cell Properties dialog.
        When Select an option of reference edge, then click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then File should be saved properly.

# Source: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
    Scenario: AOOTest-280 Extend Text  Cell Properties Effects Strikethrough
        Given New a spreadsheet.
        When Input data into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Font Effects tab page.
        When Select an option from strikethrough list, then click OK button.
        When Repeat steps 3 and 4 several times, try different strikethroughs.
        When Select a cell range which covers the cell mentioned in step 2.
        When Check strikethrough in Text and Cell Properties dialog.
        When Select a strikethrough, then click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then Applied strikethrough should be saved properly.

# Source: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
    Scenario: AOOTest-718 Extend Text  Cell Properties Alignment Horizontal
        Given New a spreadsheet.
        When Input texts into a cell, then select the cell.
        When Enter Text and Cell Properties dialog then active Alignment tab page.
        When Select an option from Horizontal list, then click OK button.
        When Repeat steps 3 and 4 several times, try different horizontal options.
        When Select a cell range which covers the cell mentioned in step 2.
        When Check horizontal alignment in Text and Cell Properties dialog.
        When Select an option from Horizontal list, then click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then Applied horizontal alignments should be saved properly.

# Source: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html
    Scenario: AOOTest-720 Extend Text  Cell Properties Alignment Text direction
        Given New a spreadsheet.
        When Input texts into a cell, then select the cell.
        When Enter Text and Cell Properties dialog then active Alignment tab page.
        When Select an option from Text direction list, then click OK button.
        When Repeat steps 2 to 4 several times, try different options.
        When Select a cell range which covers the cell mentioned in step 2.
        When Check Text direction in Text and Cell Properties dialog.
        When Select an option from Text direction, then click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then File should be saved properly.
