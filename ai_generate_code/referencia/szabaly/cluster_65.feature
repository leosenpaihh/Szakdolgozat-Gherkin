# Cluster: 65
# Referencia: szabalyalapu
# Tesztesetek száma: 3

Feature: Cluster 65

# Source: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
    Scenario: AOOTest-793 AutoText - Add several paths at the same time
        Given New a SW
        When Select menu Edit-)Auto Text
        When Click Path button
        When Click Add button,select a path,named path1,OK
        When Do step 4 several times,select different paths to add
        When Click Cancel
        When Reopen Select Paths dialog
        When Do step 5 again,Click OK button
        When Reopen Select Paths dialog
        When Click Categories button on Auto Text dialog,click the combo box Path
        Then All paths are in the list

# Source: AOOTest-794_AutoText_-_Add_the_same_path.html
    Scenario: AOOTest-794 AutoText - Add the same path
        Given New a SW
        When Select menu Edit-)Auto Text
        When Click Path button
        When Click Add button,select a path,named path1,OK
        When Click OK,and click the Path button
        When Click Add button,add the same path,OK
        When Click OK button
        When Click OK and reopen Select Paths dialog
        Then The path is not added to the list repeatedly

# Source: AOOTest-620_AutoText_-_Add_path.html
    Scenario: AOOTest-620 AutoText - Add path
        Given New a Text Document
        When Select menu Edit-)Auto Text
        When Click Path button
        When Click Add button, select a path, named path1, OK
        When Reopen the Select Paths dialog
        When Click Add button,add another path, named path2
        When Click Cancel button
        When Reopen Select Paths dialog
        When Do step 4,5, add other paths
        When Click Categories button on Auto Text dialog, click the combo box Path
        Then All paths which are in Path dialog are in the list
