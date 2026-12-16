# Cluster: 156
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 156

# Source: AOOTest-621_AutoText_-_Add_Remove_the_special_path.html
    Scenario: AOOTest-621 AutoText - Add Remove the special path
        Given New a Text Document
        When Select menu Edit-)Auto Text
        When Click Path button
        When Click Add button, select the special path, OK
        When Click OK
        When Click Path button
        When Delete the special path, OK
        When Reopen the Select Paths dialog
        Then The special path is deleted
