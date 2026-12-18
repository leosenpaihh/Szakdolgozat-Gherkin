# Cluster: 18
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 18

# Source: AOOTest-277_Extend_Text__Cell_Properties_Borders_Spacing_to_content_Not_synchronize.html
    Scenario: AOOTest-277 Extend Text  Cell Properties Borders Spacing to content Not synchronize
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input texts into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Borders tab page.
        Then Values of spacing to content are '1 pt', and Synchronize is checked by default, otherwise, customized values should display.
        When Check off Synchronize check box, then change value of spacing to content:
        Then Only the value of specific border is changed, and value of other borders should not be impacted.
        When Click OK button.
        Then Customized values should be applied properly.
        When Repeat steps 3 to 5 several times, try different values.
        Then Ditto.
        When Select a cell range which covers the cell mentioned in step 2.
        Then Cells are selected.
        When Check values of spacing to content in Text and Cell Properties dialog.
        Then Value of spacing to content of certain border should be blank if there are more than one values of this border in selected range, and Synchronize check box is unchecked if there is any cell in selected range is asynchronous.
        When Set values of spacing to content, then click OK button.
        Then Values are applied on all selected cells.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then Applied values should be saved properly.
