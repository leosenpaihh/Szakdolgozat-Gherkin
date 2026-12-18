# Cluster: 67
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 67

# Source: AOOTest-90_Table-Create_table.html
    Scenario: AOOTest-90 Table-Create table
        Given Insert a table:5 rows,4 columns
        Then table can be inserted successfully.
        When Close AOO
        Then Can close AOO successflly

# Source: AOOTest-91_Table-Insert_Delete_Row_Column.html
    Scenario: AOOTest-91 Table-Insert Delete Row Column
        Given Insert a table:5 rows,4 columns
        Then table can be inserted successfully.
        When Insert 2 rows,and 4 columns
        Then 2 rows and 4 columns can be inserted successfully,and row count change to 7,column count change to 8.
        When Delete 3 rows and 2 columns
        Then can delete row and column successfully,and row count change to 4,column count change to 6
        When Close AOO
        Then Can close AOO successflly
