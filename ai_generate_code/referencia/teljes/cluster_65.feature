# Cluster: 65
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 65

# Source: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
    Scenario: AOOTest-793 AutoText - Add several paths at the same time
        Given New a SW
        When Select menu Edit-)Auto Text
        Then The Auto Text dialog pops up
        When Click Path button
        Then The Select Paths dialog pops up
        When Click Add button,select a path,named path1,OK
        Then The path1 is added to the list
        When Do step 4 several times,select different paths to add
        Then The pathN are added to the list
        When Click Cancel
        Then The Select Paths dialog is closed
        When Reopen Select Paths dialog
        Then The pathN are not added in the list
        When Do step 5 again,Click OK button
        Then The Select Paths dialog is closed
        When Reopen Select Paths dialog
        Then The pathN are added to the list
        When Click Categories button on Auto Text dialog,click the combo box Path
        Then All paths are in the list

# Source: AOOTest-794_AutoText_-_Add_the_same_path.html
    Scenario: AOOTest-794 AutoText - Add the same path
        Given New a SW
        When Select menu Edit-)Auto Text
        Then The Auto Text dialog pops up
        When Click Path button
        Then The Select Paths dialog pops up
        When Click Add button,select a path,named path1,OK
        Then The path1 is added to the list
        When Click OK,and click the Path button
        Then The path1 exists in the list
        When Click Add button,add the same path,OK
        Then An information dialog pops up :
        When Click OK button
        Then The path is not added to the list repeatedly
        When Click OK and reopen Select Paths dialog
        Then The path is not added to the list repeatedly

# Source: AOOTest-620_AutoText_-_Add_path.html
    Scenario: AOOTest-620 AutoText - Add path
        Given New a Text Document
        When Select menu Edit-)Auto Text
        Then The Auto Text dialog pops up
        When Click Path button
        Then The Select Paths dialog pops up
        When Click Add button, select a path, named path1, OK
        Then The path1 is added to the list
        When Reopen the Select Paths dialog
        Then The path1 exists in the list
        When Click Add button,add another path, named path2
        Then The path2 is added to the list
        When Click Cancel button
        Then The Select Paths dialog is closed
        When Reopen Select Paths dialog
        Then The path2 is not in the list
        When Do step 4,5, add other paths
        Then Add successfully
        When Click Categories button on Auto Text dialog, click the combo box Path
        Then All paths which are in Path dialog are in the list
