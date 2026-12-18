# Cluster: 138
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 138

# Source: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
    Scenario: AOOTest-287 Extend Text  Cell Properties Numbers Negative numbers red
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input numbers (including positive, negative, whole number, decimal, etc.) into some cells, then select the cells.
        When Enter 'Format Cells' dialog, and active Numbers tab.
        Then Category should be General by default, and Negative numbers red check box should be disabled.
        When Change category several times.
        Then Negative numbers red check box is enabled only when category is Number, Percent or Currency.
        When Change category to Number, Percent or Currency.
        Then Category is changed, default format in format list is selected, and Negative numbers red check box is enabled.
        When Check on Negative numbers red check box.
        Then Check box is checked, and preview in preview field should update properly.
        When Click OK button.
        Then Specified number format should be applied properly, negative should display in red.
        When Select some of the cells, and check off Negative numbers red check box in dialog.
        Then Selected negative should display in default color.
        When Repeat steps 2 to 8 several times, try different categories (Number/Percent/Currency).
        Then Ditto.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.

# Source: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html
    Scenario: AOOTest-290 Extend Text  Cell Properties Numbers Thousands separator
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input numbers into some cells, then select the cells.
        When Enter 'Format Cells' dialog, and active Numbers tab.
        Then Category should be General by default, and Thousands separator check box should be disabled.
        When Change category several times.
        Then Thousands separator check box is enabled only when category is Number, Percent or Currency.
        When Change category to Number, Percent or Currency.
        Then Category is changed, default format in format list is selected, and Thousands separator check box is enabled. and Thousands separator check box is enabled or not, it depends on which format is the default.
        When Check on Thousands separator check box.
        Then Check box is checked, preview in preview field should update properly.
        When Click OK button.
        Then Specified number format should be applied properly, proper separator is inserted between thousands.
        When Select some of the cells, and check off Thousands separator check box in dialog.
        Then Separators should not be removed.
        When Repeat steps 2 to 8 several times, try different categories (Number/Percent/Currency).
        Then Ditto.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Open the file.
        Then File should be saved properly.
