# Csoport: 30
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html

Feature: Auto Text Functionality

Scenario: AOOTest-624 Insert AutoText by button
  Given I have a new text document
  When I select menu Edit-Auto Text
  And I select an AutoText entry
  And I click the Insert button
  Then the auto text is inserted to the document

Scenario: AOOTest-625 Insert AutoText by Shortcut
  Given I have a new text document
  When I input ELE1 and press F3
  Then the auto text is inserted to the document
  When I open the Auto Text dialog with Ctrl+F3
  And I check other entries shortcuts
  And I insert an Auto Text by shortcut
  Then the auto text is inserted to the document
  When I modify an entry shortcut
  And I insert it by the new shortcut
  Then the auto text is inserted to the document

Scenario: AOOTest-795 Auto Text button context menu
  Given I have a new text document
  And I have verified the basic function of Auto Text
  When I select menu Edit-Auto Text
  Then the Auto Text dialog pops up
  When I select a Category in the list
  And I click the Auto Text button
  Then the context menu is displayed
  When I select an Auto Text entry in the list
  And I click the Auto Text button
  Then the context menu is displayed
  When I switch between Category and Auto Text entry
  Then the context menu of the Auto Text button is correct
