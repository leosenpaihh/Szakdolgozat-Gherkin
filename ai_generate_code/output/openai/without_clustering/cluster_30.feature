# Cluster: 30
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
Feature: Insert AutoText by Button

  Background:
    Given I have a new text document

  Scenario: Insert AutoText entry
    When I select the menu Edit and then Auto Text
    Then the Auto Text dialog pops up
    When I select an AutoText entry and click the Insert button
    Then the auto text is inserted into the document

# Source: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
Feature: AutoText Functionality

  Background:
    Given I have a new text document

  Scenario: Insert AutoText by Shortcut
    When I input "ELE1" and press F3
    Then the auto text is inserted into the document

  Scenario: Insert AutoText from AutoText dialog
    When I open the AutoText dialog using Ctrl+F3
    And I check other entries' shortcuts
    And I try to insert AutoText by Shortcut
    Then the auto text is inserted into the document

  Scenario: Modify an entry shortcut
    When I modify an entry shortcut
    And I insert it using the new shortcut
    Then the auto text is inserted into the document

# Source: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html
Feature: Auto Text Button Context Menu Functionality

  Background:
    Given the user has opened the application

  Scenario: Verify the basic function of Auto Text
    When the user creates a new SW
    Then the Auto Text dialog should pop up
    When the user selects a category in the list and clicks the Auto Text button
    Then the context menu should be displayed
    When the user selects an Auto Text entry in the list and clicks the Auto Text button
    Then the context menu should be displayed
    When the user switches between category and Auto Text entry
    Then the context menu of the Auto Text button should be correct

