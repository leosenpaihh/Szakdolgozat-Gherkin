# Cluster: 188
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 188

# Source: AOOTest-628_AutoText_-_Select_between_Auto_Text_entry_and_Category_item.html
    Scenario: AOOTest-628 AutoText - Select between Auto Text entry and Category item
        Given New a Text Document
        When Select menu Edit-)Auto Text
        Then The Auto Text dialog pops up
        When Select an Auto Text entry
        Then The Name and Shortcut text boxes are filled with the entry name and shortcut
        When Select a category
        Then The Name and Shortcut text boxes become blank
        When Switch between Category and Auto Text entry, check the Name and Shortcut text boxes
        Then The result is correct
