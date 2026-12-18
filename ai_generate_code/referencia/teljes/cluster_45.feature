# Cluster: 45
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 4

Feature: Cluster 45

# Source: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
    Scenario: AOOTest-274 Extend Text  Cell Properties Alignment Reference edge
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input texts into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Alignment tab page.
        When Select an option of reference edge, then click OK button.
        Then Specific option should be applied.
        When Change text degrees (via sidebar, or dialog).
        Then Texts should be rotated properly.
        When Repeat step 5 several times.
        Then Ditto.
        When Repeat steps 2 to 6 several times, try different reference edge options.
        Then Ditto.
        When Select a cell range which covers the cell mentioned in step 2.
        Then Cells are selected.
        When Check degrees in Text and Cell Properties dialog.
        Then None option is selected if there are more than one reference edge options in selected range.
        When Select an option of reference edge, then click OK button.
        Then Specific option should be applied.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then File should be saved properly.

# Source: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
    Scenario: AOOTest-280 Extend Text  Cell Properties Effects Strikethrough
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input data into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Font Effects tab page.
        When Select an option from strikethrough list, then click OK button.
        Then Preview in preview field should update, and after click OK button strikethrough is applied properly.
        When Repeat steps 3 and 4 several times, try different strikethroughs.
        Then Ditto.
        When Select a cell range which covers the cell mentioned in step 2.
        Then Cells are selected.
        When Check strikethrough in Text and Cell Properties dialog.
        Then Strikethrough is blank if there are more than one strikethroughs in selected range.
        When Select a strikethrough, then click OK button.
        Then Preview in preview field should update, and after click OK button, strikethrough is applied to all selected cells.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then Applied strikethrough should be saved properly.

# Source: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
    Scenario: AOOTest-718 Extend Text  Cell Properties Alignment Horizontal
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input texts into a cell, then select the cell.
        When Enter Text and Cell Properties dialog then active Alignment tab page.
        When Select an option from Horizontal list, then click OK button.
        Then Contents in cell are horizontally aligned.
        When Repeat steps 3 and 4 several times, try different horizontal options.
        Then Ditto.
        When Select a cell range which covers the cell mentioned in step 2.
        Then Cells are selected.
        When Check horizontal alignment in Text and Cell Properties dialog.
        Then Horizontal alignment is blank if there are more than one horizontal alignments in selected range.
        When Select an option from Horizontal list, then click OK button.
        Then Contents in all cells in selected range are horizontally aligned.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then Applied horizontal alignments should be saved properly.

# Source: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html
    Scenario: AOOTest-720 Extend Text  Cell Properties Alignment Text direction
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input texts into a cell, then select the cell.
        When Enter Text and Cell Properties dialog then active Alignment tab page.
        When Select an option from Text direction list, then click OK button.
        Then Specific text direction should be applied properly.
        When Repeat steps 2 to 4 several times, try different options.
        Then Ditto.
        When Select a cell range which covers the cell mentioned in step 2.
        Then Cells are selected.
        When Check Text direction in Text and Cell Properties dialog.
        Then Text direction is blank if there are more than one direction options in selected range.
        When Select an option from Text direction, then click OK button.
        Then Specific text direction should be applied properly to contents in all selected cells.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then File should be saved properly.
