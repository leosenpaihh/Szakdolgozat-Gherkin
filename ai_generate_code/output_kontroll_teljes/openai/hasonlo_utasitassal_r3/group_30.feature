# Csoport: 30
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html

Feature: Auto Text Functionality

  Background:
    Given a new text document is created

  Scenario Outline: Insert AutoText 
    When <action>
    Then <expected_result>

    Examples: 
      | action                                                                     | expected_result                                   |
      | Select menu Edit-)Auto Text                                               | The Auto Text dialog pops up                     |
      | Select an AutoText entry, click Insert button                             | The auto text is inserted to the document        |

  Scenario Outline: Insert AutoText by Shortcut
    When <shortcut_action>
    Then <shortcut_expected_result>

    Examples:
      | shortcut_action                                                                                       | shortcut_expected_result                      |
      | Input ELE1, press F3                                                                                  | The auto text is inserted to the document     |
      | Ctrl+F3 open the Auto Text dialog, check other entries shortcut, and try to insert Auto Text by Shortcut | The auto text is inserted to the document     |
      | Modify an entry Shortcut, insert it by new shortcut                                                    | The auto text is inserted to the document     |

  Scenario: Auto Text button context menu verification
    When Select menu Edit-)Auto Text
    Then The Auto Text dialog pops up
    
    When Select a Category in the list, click Auto Text button
    Then The context menu is displayed
    
    When Select an Auto Text entry in the list, click Auto Text button
    Then The context menu is displayed
    
    When Switch between Category and Auto Text entry, check the context menu of Auto Text button
    Then The context menu is correct
