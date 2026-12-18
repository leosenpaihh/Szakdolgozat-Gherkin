# Csoport: 30
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html

Feature: AutoText functionality

  Scenario: Insert AutoText by button
    Given a new Text Document is created
    When the user selects Edit - Auto Text from the menu
    Then the Auto Text dialog pops up
    When the user selects an AutoText entry and clicks the Insert button
    Then the auto text is inserted into the document

  Scenario: Insert AutoText by shortcut
    Given a new Text Document is created
    When the user inputs ELE1 and presses F3
    Then the auto text is inserted into the document
    When the user opens the Auto Text dialog with Ctrl+F3 and checks other entries shortcuts
    And the user tries to insert Auto Text by shortcut in the document
    Then the auto text is inserted into the document
    When the user modifies an entry shortcut and inserts it by the new shortcut
    Then the auto text is inserted into the document

  Scenario: AutoText button context menu
    Given a new SW document is created
    When the user selects Edit - Auto Text from the menu
    Then the Auto Text dialog pops up
    When the user selects a Category in the list and clicks the Auto Text button
    Then the context menu is displayed correctly
    When the user selects an Auto Text entry in the list and clicks the Auto Text button
    Then the context menu is displayed correctly
    When the user switches between Category and Auto Text entry and checks the context menu of the Auto Text button
    Then the context menu is correct
