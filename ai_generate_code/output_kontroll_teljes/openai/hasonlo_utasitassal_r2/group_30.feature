# Csoport: 30
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html

Feature: AutoText Functionality

  Background:
    Given a new text document is created

  Scenario Outline: Insert AutoText by <method>
    When <action>
    Then <expected_result>

  Examples:
    | method             | action                                                                     | expected_result                               |
    | button             | select menu Edit - Auto Text                                               | The Auto Text dialog pops up                 |
    | button             | select an AutoText entry, click Insert button                             | The auto text is inserted to the document     |
    | shortcut           | input ELE1, press F3                                                       | The auto text is inserted to the document     |
    | shortcut           | Ctrl+F3 opens the Auto Text dialog, check other entries shortcut          | The auto text is inserted to the document     |
    | shortcut           | modify an entry Shortcut, insert it by new shortcut                       | The auto text is inserted to the document     |
    | context menu       | select menu Edit - Auto Text                                               | The Auto Text dialog pops up                 |
    | context menu       | select a Category in the list, click Auto Text button                     | The context menu is                          |
    | context menu       | select an Auto Text entry in the list, click Auto Text button             | The context menu is                          |
    | context menu       | switch between Category and Auto Text entry, check the context menu       | The context menu is correct                   |
