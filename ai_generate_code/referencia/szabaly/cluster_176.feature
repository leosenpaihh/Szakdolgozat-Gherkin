# Cluster: 176
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 176

# Source: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
    Scenario: AOOTest-279 Extend Text  Cell Properties Effects Overline color
        Given New a spreadsheet.
        When Input texts into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Font Effects tab page.
        When Select an option from overlining list.
        When Select a color from overline color list, then click OK button.
        When Repeat steps 3 and 5 several times, try different overline colors.
        When Select a cell range which covers the cell mentioned in step 2.
        When Check overline color in Text and Cell Properties dialog.
        When Select an option from overlining list.
        When Select a color from overline color list, then click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then Applied overline colors should be saved properly.

# Source: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html
    Scenario: AOOTest-278 Extend Text  Cell Properties Effects Individual words
        Given New a spreadsheet.
        When Input some words into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Effects tab page.
        When Select an option from overlining/strikethrough/underlining list, then check on Individual words, and click OK button.
        When Repeat steps 3 and 4 several times, try different overline/strikethrough/underline options.
        When Select a cell range which covers the cell mentioned in step 2.
        When Check in Text and Cell Properties dialog.
        When Select an option from overlining/strikethrough/underlining list, then check on Individual words, and click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then Applied overline/strikethrough/underline (with individual words on) should be saved properly.
