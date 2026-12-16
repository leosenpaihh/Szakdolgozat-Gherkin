# Cluster: 30
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
Feature: Insert AutoText by button

Scenario: Insert an AutoText entry using the Insert button
Given a new Text Document is open
When the user selects menu Edit - Auto Text
Then the Auto Text dialog pops up
When the user selects an Autotext entry and clicks the Insert button
Then the auto text is inserted into the document

# Source: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
Feature: AutoText Insertion by Shortcut

Scenario: Insert AutoText using shortcut in a text document
  Given a new Text Document is created
  When the user inputs "ELE1" and presses "F3"
  Then the AutoText is inserted to the document
  When the user opens the AutoText dialog with "Ctrl+F3"
  And checks other entries shortcuts
  And tries to insert AutoText by shortcut as before
  Then the AutoText is inserted to the document
  When the user modifies an entry shortcut
  And inserts it using the new shortcut
  Then the AutoText is inserted to the document

# Source: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html
Feature: AutoText Button Context Menu

Scenario: Verify the basic function of Auto Text
  Given I have created a new SW document
  When I select menu Edit - Auto Text
  Then the Auto Text dialog pops up
  When I select a Category in the list and click the Auto Text button
  Then the context menu is displayed
  When I select an Auto Text entry in the list and click the Auto Text button
  Then the context menu is displayed
  When I switch between Category and Auto Text entry and check the context menu of the Auto Text button
  Then the context menu is correct

