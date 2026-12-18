# Cluster: 52
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 52

# Source: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
    Scenario: AOOTest-282 Extend Text  Cell Properties Numbers Date
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input a number into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        Then Category should be General as default.
        When Change category to Date.
        Then Category is changed, default date format is selected, and preview in preview field should update properly.
        When Click OK button.
        Then Default date format should be applied properly.
        When Repeat steps 3 to 5 several times, select some other options in Format list.
        Then Specific date format should be applied properly.
        When Input a number into another cell, then repeat steps 3 to 5.
        Then Ditto.
        When Select the two cells mentioned in steps 2 and 7.
        When Enter 'Format Cells' dialog and active Numbers tab.
        Then Category should be General, once date formats of two cells are different.
        When Change category to Date, and specify a format, then click OK button.
        Then Specific date format should be applied to selected cells.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.

# Source: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
    Scenario: AOOTest-286 Extend Text  Cell Properties Numbers Language
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input a decimal into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        Then Category should be General by default.
        When Change category.
        Then Language list is enabled, and default format is selected.
        When Select an option from Language list.
        Then Language is changed, available formats in format list should update, and default format is selected.
        When Select an option from format list.
        Then Specific format is select, and preview in preview field should update properly.
        When Repeat steps 5 and 6 several times.
        Then Ditto.
        When Repeat steps 4 to 7 several times.
        Then Ditto.
        When Click OK button.
        Then Specific format should be applied properly.
        When Repeat steps 2 to 9 several times.
        Then Ditto.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.

# Source: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html
    Scenario: AOOTest-288 Extend Text  Cell Properties Numbers Percent
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input a decimal into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        Then Category should be General as default.
        When Change category to Percent.
        Then Category is changed, default percent format is selected, and preview in preview field should update properly.
        When Click OK button.
        Then Default percent format should be applied properly.
        When Repeat steps 3 to 5 several times, select some other options in Format list.
        Then Specific percent format should be applied properly.
        When Input a decimal into another cell, then repeat steps 3 to 5.
        Then Ditto.
        When Select the two cells mentioned in steps 2 and 7.
        When Enter 'Format Cells' dialog and active Numbers tab.
        Then Category should be General, once percent formats of two cells are different.
        When Change category to Percent, and specify a format, then click OK button.
        Then Specific percent format should be applied to selected cells.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.
