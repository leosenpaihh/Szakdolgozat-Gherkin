# Cluster: 149
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 149

# Source: AOOTest-698_Create_Table_with_Table_name.html
    Scenario: AOOTest-698 Create Table with Table name
        Given New a Text Document
        When Insert a table via menu 'Table-)Insert-)Table' or shortcut 'Ctrl+F12'
        When Input some string in the Name input field then click OK button
        When Open the Table Properties dialog by 'Table-)Table Properties...'
        When switch to Table tab
        When Check the String in the Name field.
        When alter the name string and then Click OK button.
        When Repeat step 4-6.
        When Select the table and then copy it
        When New SD and SC, then paste in them
        When Undo/Redo
        Then Undo/Redo successfully
