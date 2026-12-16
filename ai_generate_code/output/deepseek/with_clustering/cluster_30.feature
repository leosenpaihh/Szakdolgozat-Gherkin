# Cluster: 30
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: AutoText functionality

  Scenario: Insert AutoText by button
    Given a new text document is created
    When the user selects menu Edit - Auto Text
    Then the Auto Text dialog pops up
    When the user selects an AutoText entry and clicks the Insert button
    Then the auto text is inserted into the document

  Scenario: Insert AutoText by shortcut
    Given a new text document is created
    When the user inputs ELE1 and presses F3
    Then the auto text is inserted into the document
    When the user opens the Auto Text dialog with Ctrl+F3, checks other entries' shortcuts, and tries to insert Auto Text by shortcut in the document as in step 2
    Then the auto text is inserted into the document
    When the user modifies an entry's shortcut and inserts it by the new shortcut
    Then the auto text is inserted into the document

  Scenario: Auto Text button context menu
    Given a new SW document is created
    When the user selects menu Edit - Auto Text
    Then the Auto Text dialog pops up
    When the user selects a Category in the list and clicks the Auto Text button
    Then the context menu is displayed
    When the user selects an Auto Text entry in the list and clicks the Auto Text button
    Then the context menu is displayed
    When the user switches between Category and Auto Text entry and checks the context menu of the Auto Text button
    Then the context menu is correct