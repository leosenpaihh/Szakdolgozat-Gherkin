# Csoport: 30
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html

Feature: AutoText Functionality

  Background:
    Given a new text document 

  Scenario: Insert AutoText by button
    When I select menu Edit -> Auto Text
    Then the Auto Text dialog pops up
    And I select an AutoText entry and click the Insert button
    Then the auto text is inserted to the document

  Scenario: Insert AutoText by Shortcut
    When I input "ELE1" and press F3
    Then the auto text is inserted to the document
    When I press Ctrl+F3 to open the Auto Text dialog, check other entries shortcut
    And I try to insert Auto Text by Shortcut in the document just like step 2
    Then the auto text is inserted to the document
    When I modify an entry Shortcut and insert it by new shortcut
    Then the auto text is inserted to the document

  Scenario: Verify AutoText button context menu
    When I select menu Edit -> Auto Text
    Then the Auto Text dialog pops up
    When I select a Category in the list and click Auto Text button
    Then the context menu is displayed
    When I select an Auto Text entry in the list and click Auto Text button
    Then the context menu is displayed
    When I switch between Category and Auto Text entry to check the context menu of Auto Text button
    Then the context menu is correct
