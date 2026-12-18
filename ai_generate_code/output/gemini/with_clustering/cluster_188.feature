# Cluster: 188
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 188
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-628_AutoText_-_Select_between_Auto_Text_entry_and_Category_item.html
Feature: Auto Text entry and Category item selection

Scenario: Select between Auto Text entry and Category item
    Given a new text document
    When the user selects Edit then Auto Text from the menu
    Then the Auto Text dialog pops up
    When the user selects an Auto Text entry
    Then the Name and Shortcut text boxes are filled with the entry name and shortcut
    When the user selects a category
    Then the Name and Shortcut text boxes become blank
    And the user switches between Category and Auto Text entry
    Then the Name and Shortcut text boxes display the correct information

