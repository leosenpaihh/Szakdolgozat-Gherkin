# Cluster: 66
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 66

# Source: AOOTest-700_Nested_Table_-_Column_Width.html
    Scenario: AOOTest-700 Nested Table - Column Width
        Given New a Text Document
        When Create a table, insert another table in a cell, input some data in inner table
        When Select menu Table-)AutoFit-)Column Width
        When Modify width,OK
        Then Set correctly

# Source: AOOTest-683_20121024_AutoFit_-_Column.html
    Scenario: AOOTest-683 20121024 AutoFit - Column
        Given New a Text Document
        When Create a table, insert another table in a cell, input some data in inner table, make sure the string length is different.
        When Move cursor to the inner table ,change column width, select menu Table-)AutoFit-)Optimal Column Width
        When Undo/Redo
        Then Successfully
