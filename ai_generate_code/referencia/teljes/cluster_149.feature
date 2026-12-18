# Cluster: 149
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 149

# Source: AOOTest-698_Create_Table_with_Table_name.html
    Scenario: AOOTest-698 Create Table with Table name
        Given New a Text Document
        When Insert a table via menu 'Table-)Insert-)Table' or shortcut 'Ctrl+F12'
        Then 'Create Table' dialog pops up
        When Input some string in the Name input field then click OK button
        Then 'Create Table' dialog closed and the table was inserted into the document successfully
        When Open the Table Properties dialog by 'Table-)Table Properties...'
        Then 'Table Properties' dialog pop up
        When switch to Table tab
        When Check the String in the Name field.
        Then It should same as you input in step 3.
        When alter the name string and then Click OK button.
        When Repeat step 4-6.
        Then All should be correct.
        When Select the table and then copy it
        When New SD and SC, then paste in them
        Then Paste successfully.
        When Undo/Redo
        Then Undo/Redo successfully
