# Cluster: 30
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
Feature: Insert AutoText by button

  Scenario: Insert AutoText into a document using the Insert button
    Given I have a new text document
    When I select the menu Edit then Auto Text
    Then the Auto Text dialog pops up
    When I select an Autotext entry
    And I click the Insert button
    Then the auto text is inserted into the document

# Source: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
Feature: AutoText - Insert AutoText by Shortcut

  Background:
    Given a new text document is opened

  Scenario: Insert AutoText by shortcut
    When I input "ELE1" and press "F3"
    Then the auto text is inserted to the document

  Scenario: Insert AutoText via AutoText dialog
    When I press "Ctrl+F3" to open the Auto Text dialog
    And I check other entries shortcuts
    And I insert an Auto Text by shortcut in the document
    Then the auto text is inserted to the document

  Scenario: Modify an entry shortcut and insert via new shortcut
    When I modify an entry shortcut
    And I insert it by the new shortcut
    Then the auto text is inserted to the document

# Source: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html
Feature: Auto Text button context menu

Scenario: Verify the basic function of Auto Text
Given a new SW document
When I select menu Edit then Auto Text
Then the Auto Text dialog pops up
And I select a Category in the list and click the Auto Text button
Then the context menu is displayed
And I select an Auto Text entry in the list and click the Auto Text button
Then the context menu is displayed
And I switch between Category and Auto Text entry
Then the context menu of the Auto Text button is correct

