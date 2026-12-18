# Cluster: 50
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 50

# Source: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
    Scenario: AOOTest-283 Extend Text  Cell Properties Numbers Format code Color
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Enter a decimal into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        Then Category should be General as default, and Format code field is disabled.
        When Change category.
        Then Category is changed, default format in format list is selected, and related format code displays in Format code field.
        When Enter your format code (including specific colors), into Format code field.
        Then Customized format code is entered, and preview in preview field should update properly.
        When Make sure the customized format code is not duplicated with any pre-defined one, and click Add button.
        Then New format is added into format list of related category.
        When Click OK button.
        Then New format should be properly applied.
        When Repeat steps 2 to 7 several times.
        Then Ditto.
        When Enter a decimal into one cell, then select the cell.
        When Apply a customized format via dialog.
        Then Specific format should be properly applied.
        When Repeat steps 9 and 10 several times.
        Then Ditto.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly. Customized format codes should not be removed when perform undo.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.

# Source: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
    Scenario: AOOTest-284 Extend Text  Cell Properties Numbers Format code Decimal places
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Enter a decimal into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        Then Category should be General as default, and Format code field is disabled.
        When Change category.
        Then Category is changed, default format in format list is selected, and related format code displays in Format code field.
        When Enter your format code (using #/0/?) into Format code field.
        Then Customized format code is entered, and preview in preview field should update properly.
        When Make sure the customized format code is not duplicated with any pre-defined one, and click Add button.
        Then New format is added into format list of related category.
        When Click OK button.
        Then New format should be properly applied.
        When Repeat steps 2 to 7 several times.
        Then Ditto.
        When Enter a decimal into one cell, then select the cell.
        When Apply a customized format via dialog.
        Then Specific format should be properly applied.
        When Repeat steps 9 and 10 several times.
        Then Ditto.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly. Customized format codes should not be removed when perform undo.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.

# Source: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
    Scenario: AOOTest-285 Extend Text  Cell Properties Numbers Format code Use native characters 
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Enter a decimal into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        Then Category should be General as default, and Format code field is disabled.
        When Change category.
        Then Category is changed, default format in format list is selected, and related format code displays in Format code field.
        When Enter your format code (display number using native characters), into Format code field.
        Then Customized format code is entered, and preview in preview field should update properly.
        When Make sure the customized format code is not duplicated with any pre-defined one, and click Add button.
        Then New format is added into format list of related category.
        When Click OK button.
        Then New format should be properly applied.
        When Repeat steps 2 to 7 several times.
        Then Ditto.
        When Enter a decimal into one cell, then select the cell.
        When Apply a customized format via dialog.
        Then Specific format should be properly applied.
        When Repeat steps 9 and 10 several times.
        Then Ditto.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly. Customized format codes should not be removed when perform undo.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.
