# Csoport: 30
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html

Feature: AutoText functionality

  Scenario: AOOTest-624 AutoText - Insert AutoText by button
    Given New a Text Document
    When Select menu Edit-)Auto Text
    Then The Auto Text dialog pops up
    When Select an Autotext entry, click Insert button
    Then The auto text is insert to the document

  Scenario: AOOTest-625 AutoText - Insert AutoText by Shortcut
    Given New a Text Document
    When Input ELE1, press F3
    Then The auto text is inserted to the document
    When Ctrl+F3 open the Auto Text dialog, check other entries shortcut, and try to insert Auto Text by Shortcut in document just like step 2
    Then The auto text is inserted to the document
    When Modify an entry Shortcut, insert it by new shortcut
    Then The auto text is inserted to the document

  Scenario: AOOTest-795 AutoText - Auto Text button context menu
    Given verify the basic function of Auto Text
    And New a SW
    When Select menu Edit-)Auto Text
    Then The Auto Text dialog pops up
    When Select a Category in the list, click Auto Text button
    Then The context menu is
    When Select an Auto Text entry in the list, click Auto Text button
    Then The context menu is
    When Switch between Category and Auto Text entry, check the context menu of Auto Text button
    Then The context menu is correct
