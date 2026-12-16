# Cluster: 30
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Auto Text management in Text Document

Background:
Given a new text document is open

Scenario: Insert AutoText by button
When I select menu "Edit > Auto Text"
Then the Auto Text dialog should pop up
When I select an AutoText entry and click the "Insert" button
Then the auto text should be inserted into the document

Scenario Outline: Insert AutoText by Shortcut
When I input "<shortcut>" and press "F3"
Then the auto text should be inserted into the document

Examples:
| shortcut |
| ELE1     |

Scenario: Verify Auto Text button context menu
When I select menu "Edit > Auto Text"
Then the Auto Text dialog should pop up
When I select a Category in the list and click the "Auto Text" button
Then the context menu should be visible
When I select an Auto Text entry in the list and click the "Auto Text" button
Then the context menu should be visible
When I switch between Category and Auto Text entry
Then the context menu of the Auto Text button should be correct