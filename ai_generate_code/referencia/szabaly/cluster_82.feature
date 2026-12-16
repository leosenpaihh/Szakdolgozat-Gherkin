# Cluster: 82
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 82

# Source: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
    Scenario: AOOTest-275 Extend Text  Cell Properties Alignment Shrink to fit cell size
        Given New a spreadsheet.
        When Input many texts into a cell, so that texts can not display completely in one cell, then select the cell.
        When Enter 'Format Cells' dialog then active Alignment tab page.
        When Click on Shrink to fit cell size several times.
        When Check on Shrink to fit cell size, then click OK button.
        When Select a cell range which covers the cell mentioned in step 2.
        When Check Shrink to fit cell size in Text and Cell Properties dialog.
        When Click on Shrink to fit cell size several times.
        When Set Shrink to fit cell size as 'Don't care' then click OK button.
        When Repeat steps 6 and 7, then set Shrink to fit cell size as 'Unchecked' and click OK button.
        When Repeat steps 6 and 7, then set Shrink to fit cell size as 'Checked' and click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then Shrank states should be saved properly.

# Source: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html
    Scenario: AOOTest-273 Extend Text  Cell Properties Alignment Asian layout mode
        Given New a spreadsheet.
        When Check on 'Show UI elements for East Asian writings' in Tools -) Options -) Language Settings -) Languages.
        When Input some contents into some cells, then select the cells.
        When Enter 'Format Cells' dialog then active Alignment tab page.
        When Click on Vertically stacked several times.
        When Check on Vertically stacked, then click OK button.
        When Select some cells mentioned in step 3, then enter Text and Cell Properties dialog and active Alignment tab page.
        When Click on Asian layout mode several times.
        When Check on Asian layout mode, then click OK button.
        When Select all cells mentioned in step 2.
        When Check Asian layout mode in 'Format Cells' dialog.
        When Click on Asian layout mode several times.
        When Set Asian layout mode as 'Don't care' then click OK button.
        When Repeat steps 6 and 7, then set Vertically stacked as 'Unchecked' and click OK button.
        When Repeat steps 6 and 7, then set Vertically stacked as 'Checked' and click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then Vertically stacked states should be saved properly.
