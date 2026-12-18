# Cluster: 82
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 82

# Source: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
    Scenario: AOOTest-275 Extend Text  Cell Properties Alignment Shrink to fit cell size
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input many texts into a cell, so that texts can not display completely in one cell, then select the cell.
        When Enter 'Format Cells' dialog then active Alignment tab page.
        When Click on Shrink to fit cell size several times.
        Then State of Shrink to fit cell size changes between 'Checked' and 'Unchecked'.
        When Check on Shrink to fit cell size, then click OK button.
        Then Texts in selected cell display properly.
        When Select a cell range which covers the cell mentioned in step 2.
        Then Cells are selected.
        When Check Shrink to fit cell size in Text and Cell Properties dialog.
        Then 1. State of Shrink to fit cell size is 'Don't care' if there are more than one states in selected cells.
        When Click on Shrink to fit cell size several times.
        Then State of Shrink to fit cell size changes among 'Checked', 'Unchecked' and 'Don't care'.
        When Set Shrink to fit cell size as 'Don't care' then click OK button.
        Then Cells in selected range should keep original state respectively.
        When Repeat steps 6 and 7, then set Shrink to fit cell size as 'Unchecked' and click OK button.
        Then None cell in selected range is shrank.
        When Repeat steps 6 and 7, then set Shrink to fit cell size as 'Checked' and click OK button.
        Then All cells in selected range are shrank.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then Shrank states should be saved properly.

# Source: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html
    Scenario: AOOTest-273 Extend Text  Cell Properties Alignment Asian layout mode
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Check on 'Show UI elements for East Asian writings' in Tools -) Options -) Language Settings -) Languages.
        When Input some contents into some cells, then select the cells.
        When Enter 'Format Cells' dialog then active Alignment tab page.
        When Click on Vertically stacked several times.
        Then State of Vertically stacked changes between 'Checked' and 'Unchecked'. and Text degrees and Reference edge are disabled when Vertically stacked is checked.
        When Check on Vertically stacked, then click OK button.
        Then Texts in selected cells should be vertically stacked.
        When Select some cells mentioned in step 3, then enter Text and Cell Properties dialog and active Alignment tab page.
        When Click on Asian layout mode several times.
        Then State of Asian layout mode changes between 'Checked' and 'Unchecked'.
        When Check on Asian layout mode, then click OK button.
        Then Texts in selected cells should display properly.
        When Select all cells mentioned in step 2.
        When Check Asian layout mode in 'Format Cells' dialog.
        Then 1. State of Asian layout mode is 'Don't care' if there are more than one states in selected cells.
        When Click on Asian layout mode several times.
        Then State of Asian layout mode changes among 'Checked', 'Unchecked' and 'Don't care'.
        When Set Asian layout mode as 'Don't care' then click OK button.
        Then Cells in selected range should keep original state respectively.
        When Repeat steps 6 and 7, then set Vertically stacked as 'Unchecked' and click OK button.
        Then None cell in selected range is in Asian layout mode.
        When Repeat steps 6 and 7, then set Vertically stacked as 'Checked' and click OK button.
        Then All cells in selected range are in Asian layout mode.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then Vertically stacked states should be saved properly.
