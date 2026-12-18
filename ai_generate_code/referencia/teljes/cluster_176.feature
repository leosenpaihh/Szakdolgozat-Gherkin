# Cluster: 176
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 176

# Source: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
    Scenario: AOOTest-279 Extend Text  Cell Properties Effects Overline color
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input texts into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Font Effects tab page.
        Then Overline color is disable when overlining is '(Without)' or blank.
        When Select an option from overlining list.
        Then Overline color is enabled, and 'Automatic' is selected by default.
        When Select a color from overline color list, then click OK button.
        Then Preview in preview field should update, and after click OK button, overline color is applied properly.
        When Repeat steps 3 and 5 several times, try different overline colors.
        Then Ditto.
        When Select a cell range which covers the cell mentioned in step 2.
        Then Cells are selected.
        When Check overline color in Text and Cell Properties dialog.
        Then Overline color is disable when overlining is '(Without)' or blank..
        When Select an option from overlining list.
        Then Overline color is enabled, and 'Automatic' is selected by default.
        When Select a color from overline color list, then click OK button.
        Then Preview in preview field should update, and after click OK button, overline color is applied properly.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then Applied overline colors should be saved properly.

# Source: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html
    Scenario: AOOTest-278 Extend Text  Cell Properties Effects Individual words
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input some words into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Effects tab page.
        Then Individual words check box is enable when any of Overlining, Strikethrough and Underlining is not blank nor '(Without)', otherwise individual words is disabled.
        When Select an option from overlining/strikethrough/underlining list, then check on Individual words, and click OK button.
        Then Preview in preview field should update and Overline/Strikethrough/Underline is properly applied with individual words on after click OK button.
        When Repeat steps 3 and 4 several times, try different overline/strikethrough/underline options.
        Then Ditto.
        When Select a cell range which covers the cell mentioned in step 2.
        Then Cells are selected.
        When Check in Text and Cell Properties dialog.
        Then Individual words check box is enable when any of Overlining, Strikethrough and Underlining is not blank nor '(Without)', otherwise individual words is disabled.
        When Select an option from overlining/strikethrough/underlining list, then check on Individual words, and click OK button.
        Then Preview in preview field should update, and after click OK button, Overline/Strikethrough/Underline is properly applied to all selected cells, with individual words on.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then Applied overline/strikethrough/underline (with individual words on) should be saved properly.
