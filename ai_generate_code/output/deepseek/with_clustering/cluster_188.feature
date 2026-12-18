# Cluster: 188
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 188
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-628_AutoText_-_Select_between_Auto_Text_entry_and_Category_item.html
Feature: AutoText - Select between Auto Text entry and Category item

  Scenario: Switch between Auto Text entry and category and verify Name and Shortcut fields
    Given a new Text Document is created
    When the user selects menu Edit - Auto Text
    Then the Auto Text dialog pops up
    When the user selects an Auto Text entry
    Then the Name and Shortcut text boxes are filled with the entry name and shortcut
    When the user selects a category
    Then the Name and Shortcut text boxes become blank
    When the user switches between Category and Auto Text entry
    Then the Name and Shortcut text boxes are correct

