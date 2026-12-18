# Csoport: 30
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html

Feature: AutoText Functionality

  Background:
    Given a new text document is created

  Scenario Outline: Insert AutoText by button
    When the user selects menu Edit -> Auto Text
    Then the Auto Text dialog pops up
    When the user selects an AutoText entry and clicks the Insert button
    Then the auto text is inserted to the document

  Scenario Outline: Insert AutoText by shortcut
    When the user inputs "<entry>" and presses F3
    Then the auto text is inserted to the document
    When the user opens the Auto Text dialog using Ctrl+F3, checks other entries shortcut, and tries to insert Auto Text by Shortcut in the document
    Then the auto text is inserted to the document
    When the user modifies an entry shortcut and inserts it by the new shortcut
    Then the auto text is inserted to the document

  Scenario Outline: AutoText button context menu verification
    When the user selects menu Edit -> Auto Text
    Then the Auto Text dialog pops up
    When the user selects a Category in the list and clicks the Auto Text button
    Then the context menu is displayed
    When the user selects an Auto Text entry in the list and clicks the Auto Text button
    Then the context menu is displayed
    When the user switches between Category and Auto Text entry and checks the context menu of the Auto Text button
    Then the context menu is correct

  Examples:
    | entry   |
    | ELE1    |
    | Autotext entry 1 | 
    | Autotext entry 2 |
