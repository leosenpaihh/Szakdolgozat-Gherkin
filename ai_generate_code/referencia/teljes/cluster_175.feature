# Cluster: 175
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 175

# Source: AOOTest-289_Extend_Text__Cell_Properties_Numbers_Text_Enter_numbers_first.html
    Scenario: AOOTest-289 Extend Text  Cell Properties Numbers Text Enter numbers first
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input numbers into a cell range, say enter 1, 2, 3 into cell A1, A2, A3 respectively.
        When Input a formula into another cell, refers to cells mentioned in step 2, say input =sum(A1:A3) into A4.
        When Select one cell mentioned in step 2.
        When Enter 'Format Cells' dialog and active Numbers tab.
        Then Category should be General as default.
        When Change category to Text.
        Then Category is changed.
        When Click OK button.
        Then Number in the selected cell remains number, it won't be converted to text. And the formula result should not update.
        When Enter a number into the selected cell again, and press Enter.
        Then The entered number is formatted as text, it should be left-justified, and the formula result should update properly.
        When Select the cell again, and change the category back to General via 'Format Cells' dialog.
        Then Content in the selected cell remains text, it won't be converted to number. And the formula result should not update.
        When Repeat step 8.
        Then Content in the selected cell is formatted as number, and the formula result should update properly.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.
