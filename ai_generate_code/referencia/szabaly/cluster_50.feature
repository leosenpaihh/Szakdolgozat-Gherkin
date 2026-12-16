# Cluster: 50
# Referencia: szabalyalapu
# Tesztesetek száma: 3

Feature: Cluster 50

# Source: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
    Scenario: AOOTest-283 Extend Text  Cell Properties Numbers Format code Color
        Given New a spreadsheet.
        When Enter a decimal into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        When Change category.
        When Enter your format code (including specific colors), into Format code field.
        When Make sure the customized format code is not duplicated with any pre-defined one, and click Add button.
        When Click OK button.
        When Repeat steps 2 to 7 several times.
        When Enter a decimal into one cell, then select the cell.
        When Apply a customized format via dialog.
        When Repeat steps 9 and 10 several times.
        When Undo several times, then redo several times.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.

# Source: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
    Scenario: AOOTest-284 Extend Text  Cell Properties Numbers Format code Decimal places
        Given New a spreadsheet.
        When Enter a decimal into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        When Change category.
        When Enter your format code (using #/0/?) into Format code field.
        When Make sure the customized format code is not duplicated with any pre-defined one, and click Add button.
        When Click OK button.
        When Repeat steps 2 to 7 several times.
        When Enter a decimal into one cell, then select the cell.
        When Apply a customized format via dialog.
        When Repeat steps 9 and 10 several times.
        When Undo several times, then redo several times.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.

# Source: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
    Scenario: AOOTest-285 Extend Text  Cell Properties Numbers Format code Use native characters 
        Given New a spreadsheet.
        When Enter a decimal into one cell, then select the cell.
        When Enter 'Format Cells' dialog and active Numbers tab.
        When Change category.
        When Enter your format code (display number using native characters), into Format code field.
        When Make sure the customized format code is not duplicated with any pre-defined one, and click Add button.
        When Click OK button.
        When Repeat steps 2 to 7 several times.
        When Enter a decimal into one cell, then select the cell.
        When Apply a customized format via dialog.
        When Repeat steps 9 and 10 several times.
        When Undo several times, then redo several times.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.
