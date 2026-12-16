# Cluster: 30
# AI: OPENAI
# Tesztesetek száma: 3

Feature: AutoText Functionality

  Background:
    Given a user has opened a new text document

  Scenario Outline: Insert AutoText by button
    When the user selects the menu Edit -> Auto Text
    Then the Auto Text dialog pops up
    When the user selects an AutoText entry and clicks the Insert button
    Then the auto text is inserted into the document

  Examples:
    | AutoText Entry          |
    | New a Text Document     |

  Scenario Outline: Insert AutoText by Shortcut
    When the user inputs "<entry>" and presses F3
    Then the auto text is inserted into the document
    When the user presses Ctrl+F3 to open the Auto Text dialog
    And checks other entries for shortcut
    And tries to insert Auto Text by Shortcut
    Then the auto text is inserted into the document
    When the user modifies an entry's shortcut and inserts it using the new shortcut
    Then the auto text is inserted into the document

  Examples:
    | entry   |
    | ELE1    |

  Scenario: Verify AutoText button context menu functionality
    When the user selects the menu Edit -> Auto Text
    Then the Auto Text dialog pops up
    When the user selects a Category from the list and clicks the Auto Text button
    Then the context menu is displayed
    When the user selects an Auto Text entry from the list and clicks the Auto Text button
    Then the context menu is displayed
    When the user switches between Category and Auto Text entry
    Then the context menu of the Auto Text button is correct