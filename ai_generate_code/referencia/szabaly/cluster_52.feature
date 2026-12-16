# Cluster: 52
# Referencia: szabalyalapu
# Tesztesetek száma: 3

Feature: Cluster 52

# Source: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
    Scenario: AOOTest-282 Extend Text  Cell Properties Numbers Date
        Given New a spreadsheet.
        When Input a number into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        When Change category to Date.
        When Click OK button.
        When Repeat steps 3 to 5 several times, select some other options in Format list.
        When Input a number into another cell, then repeat steps 3 to 5.
        When Select the two cells mentioned in steps 2 and 7.
        When Enter 'Format Cells' dialog and active Numbers tab.
        When Change category to Date, and specify a format, then click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.

# Source: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
    Scenario: AOOTest-286 Extend Text  Cell Properties Numbers Language
        Given New a spreadsheet.
        When Input a decimal into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        When Change category.
        When Select an option from Language list.
        When Select an option from format list.
        When Repeat steps 5 and 6 several times.
        When Repeat steps 4 to 7 several times.
        When Click OK button.
        When Repeat steps 2 to 9 several times.
        When Undo several times, then redo several times.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.

# Source: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html
    Scenario: AOOTest-288 Extend Text  Cell Properties Numbers Percent
        Given New a spreadsheet.
        When Input a decimal into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        When Change category to Percent.
        When Click OK button.
        When Repeat steps 3 to 5 several times, select some other options in Format list.
        When Input a decimal into another cell, then repeat steps 3 to 5.
        When Select the two cells mentioned in steps 2 and 7.
        When Enter 'Format Cells' dialog and active Numbers tab.
        When Change category to Percent, and specify a format, then click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.
