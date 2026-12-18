# Cluster: 188
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 188
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-628_AutoText_-_Select_between_Auto_Text_entry_and_Category_item.html
Feature: Auto Text Selection

  Background: 
    Given I have opened the application

  Scenario: Select between Auto Text entry and Category item
    When I create a new text document
    And I select the menu Edit -> Auto Text
    Then the Auto Text dialog pops up
    When I select an Auto Text entry
    Then the Name and Shortcut text boxes are filled with the entry name and shortcut
    When I select a category
    Then the Name and Shortcut text boxes become blank
    When I switch between Category and Auto Text entry
    Then the result is correct

