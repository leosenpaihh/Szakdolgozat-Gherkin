# Cluster: 67
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 67

# Source: AOOTest-90_Table-Create_table.html
    Scenario: AOOTest-90 Table-Create table
        Given Insert a table:5 rows,4 columns
        When Close AOO
        Then Can close AOO successflly

# Source: AOOTest-91_Table-Insert_Delete_Row_Column.html
    Scenario: AOOTest-91 Table-Insert Delete Row Column
        Given Insert a table:5 rows,4 columns
        When Insert 2 rows,and 4 columns
        When Delete 3 rows and 2 columns
        When Close AOO
        Then Can close AOO successflly
