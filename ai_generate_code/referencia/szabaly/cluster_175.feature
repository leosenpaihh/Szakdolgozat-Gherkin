# Cluster: 175
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 175

# Source: AOOTest-289_Extend_Text__Cell_Properties_Numbers_Text_Enter_numbers_first.html
    Scenario: AOOTest-289 Extend Text  Cell Properties Numbers Text Enter numbers first
        Given New a spreadsheet.
        When Input numbers into a cell range, say enter 1, 2, 3 into cell A1, A2, A3 respectively.
        When Input a formula into another cell, refers to cells mentioned in step 2, say input =sum(A1:A3) into A4.
        When Select one cell mentioned in step 2.
        When Enter 'Format Cells' dialog and active Numbers tab.
        When Change category to Text.
        When Click OK button.
        When Enter a number into the selected cell again, and press Enter.
        When Select the cell again, and change the category back to General via 'Format Cells' dialog.
        When Repeat step 8.
        When Undo several times, then redo several times.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.
