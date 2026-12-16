# Cluster: 138
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 138

# Source: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
    Scenario: AOOTest-287 Extend Text  Cell Properties Numbers Negative numbers red
        Given New a spreadsheet.
        When Input numbers (including positive, negative, whole number, decimal, etc.) into some cells, then select the cells.
        When Enter 'Format Cells' dialog, and active Numbers tab.
        When Change category several times.
        When Change category to Number, Percent or Currency.
        When Check on Negative numbers red check box.
        When Click OK button.
        When Select some of the cells, and check off Negative numbers red check box in dialog.
        When Repeat steps 2 to 8 several times, try different categories (Number/Percent/Currency).
        When Undo several times, then redo several times.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.

# Source: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html
    Scenario: AOOTest-290 Extend Text  Cell Properties Numbers Thousands separator
        Given New a spreadsheet.
        When Input numbers into some cells, then select the cells.
        When Enter 'Format Cells' dialog, and active Numbers tab.
        When Change category several times.
        When Change category to Number, Percent or Currency.
        When Check on Thousands separator check box.
        When Click OK button.
        When Select some of the cells, and check off Thousands separator check box in dialog.
        When Repeat steps 2 to 8 several times, try different categories (Number/Percent/Currency).
        When Undo several times, then redo several times.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.
