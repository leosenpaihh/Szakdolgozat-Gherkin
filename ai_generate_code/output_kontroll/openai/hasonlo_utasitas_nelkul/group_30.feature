# Csoport: 30
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html

Feature: AutoText Insertion Functionality

  Background:
    Given a new text document is created

  Scenario: Insert AutoText by button
    When the user selects the menu Edit and clicks on Auto Text
    Then the Auto Text dialog pops up
    When the user selects an AutoText entry and clicks the Insert button
    Then the auto text is inserted into the document

  Scenario: Insert AutoText by shortcut
    When the user inputs ELE1 and presses F3
    Then the auto text is inserted into the document
    When the user presses Ctrl+F3 to open the Auto Text dialog
    And the user checks for other entries shortcut and tries to insert Auto Text by shortcut in the document
    Then the auto text is inserted into the document
    When the user modifies an entry shortcut and inserts it using the new shortcut
    Then the auto text is inserted into the document

  Scenario: Verify AutoText button context menu
    When the user selects the menu Edit and clicks on Auto Text
    Then the Auto Text dialog pops up
    When the user selects a category in the list and clicks the Auto Text button
    Then the context menu is displayed
    When the user selects an Auto Text entry in the list and clicks the Auto Text button
    Then the context menu is displayed
    When the user switches between the category and Auto Text entry and checks the context menu of the Auto Text button
    Then the context menu is correct
