# Cluster: 156
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 156

# Source: AOOTest-621_AutoText_-_Add_Remove_the_special_path.html
    Scenario: AOOTest-621 AutoText - Add Remove the special path
        Given New a Text Document
        When Select menu Edit-)Auto Text
        Then The Auto Text dialog pops up
        When Click Path button
        Then The Select Paths dialog pops up
        When Click Add button, select the special path, OK
        Then The special path is added to the list
        When Click OK
        Then The Select Paths dialog is closed.
        When Click Path button
        Then The Select Paths dialog pops up
        When Delete the special path, OK
        Then The Select Paths dialog is closed.
        When Reopen the Select Paths dialog
        Then The special path is deleted
