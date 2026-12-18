# Cluster: 193
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 193

# Source: AOOTest-276_Extend_Text__Cell_Properties_Alignment_Text_degree.html
    Scenario: AOOTest-276 Extend Text  Cell Properties Alignment Text degree
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input texts into a cell, then select the cell.
        When Enter 'Format Cells' dialog then Alignment tab page.
        When Type some characters into degrees field.
        Then Characters won't be accepted.
        When Type a whole number that larger than 359 into degrees field.
        Then Degrees value will be 359.
        When Type a decimal which is between 0 and 359 into degrees field.
        Then Only whole number is input.
        When Type a whole number that is between 0 and 359 into degrees field.
        Then Value is input, and knob should be updated properly.
        When Click OK button.
        Then Specific degrees should be applied to the texts.
        When Repeat steps 2, 3, 7 and 8 several times, try different values.
        Then Ditto.
        When Select a cell range which covers the cell mentioned in step 2.
        Then Cells are selected.
        When Check degrees in Text and Cell Properties dialog.
        Then Degrees is blank if there are more than one degree values in selected range.
        When Set degrees value, then click OK button.
        Then Specific degrees should be applied to the selected texts.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then File should be saved properly.
