# Cluster: 72
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 72

# Source: AOOTest-707_Number_Format.html
    Scenario: AOOTest-707 Number Format
        Given New a Text Document
        When Create a table, input some Number in cells
        When Click 'Table-)Number Format...'
        Then Number Format dialog pop up
        When Change Category to 'Number'
        When In Options section, Change the 'Decimal places' to 5 and 'Leading zeroes' to 4.
        When Check on 'Negative numbers red' and 'Thousands separator'
        When Click OK button
        Then Number Format dialog closed, the number in the cell should change the format as you setting in the dialog.
        When Copy the cell Number then paste it to another table cell
        Then Paste successfully and the format should be kept.
        When Undo/Redo
        Then Undo/Redo successfully

# Source: AOOTest-708_Number_Format_-_Currency.html
    Scenario: AOOTest-708 Number Format - Currency
        Given New a Text Document
        When Create a table and input some numbers in cells
        When Click 'Table-)Number Format...'
        Then Number Format dialog pop up
        When Change Category to 'Currency'
        When Select one Format
        When Click OK button
        Then Number Format dialog closed, the number in the cell should change the format as you setting in the dialog.
        When Copy the cell Number then paste it to another table cell
        Then Paste successfully and the format should be kept.
        When Undo/Redo
        Then Undo/Redo successfully
