# Csoport: 30
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html

Feature: AutoText functionality

Background:
Given a new text document is open

Scenario: Insert AutoText by button
When I select menu "Edit" then "Auto Text"
And I select an AutoText entry
And I click the "Insert" button
Then the auto text is inserted into the document

Scenario Outline: Insert AutoText by shortcut
When I input the shortcut "<shortcut>" and press "F3"
Then the auto text is inserted into the document
Examples:
| shortcut |
| ELE1     |

Scenario: Verify AutoText button context menu
When I select menu "Edit" then "Auto Text"
And I select a Category in the list
And I click the "Auto Text" button
Then the context menu is displayed
When I select an Auto Text entry in the list
And I click the "Auto Text" button
Then the context menu is displayed
When I switch between Category and Auto Text entry
Then the context menu of the Auto Text button is correct
