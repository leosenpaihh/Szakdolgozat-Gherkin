# Cluster: 64
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 64
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-804_Edit_paragraph_Alignment.html
Feature: Edit Paragraph Alignment in Apache OpenOffice

  Background: 
    Given Apache OpenOffice is launched
    And a new document is created

  Scenario: Change paragraph alignment and verify functionality
    When I input one paragraph
    And I change the paragraph alignment several times using the icon button in the 'Context Sensitive' Toolbar
    Then the paragraph alignment should change successfully
    And I undo the last action randomly
    Then the undo functionality should work normally
    And I redo the last action randomly
    Then the redo functionality should work normally
    And I set the paragraph style to Bullet 1
    Then the paragraph style should be set successfully
    And I change the paragraph alignment several times using shortcut keys (Ctrl+E, Ctrl+L)
    Then the paragraph alignment should change successfully
    And I undo the last action randomly
    Then the undo functionality should work normally
    And I redo the last action randomly
    Then the redo functionality should work normally
    And I set paragraph properties (Indent, Numbering Style, Borders, Background)
    Then the paragraph properties should be set successfully
    And I change the paragraph alignment several times using the 'Paragraph Properties - Alignment' dialog
    Then the paragraph alignment should change successfully
    And I undo the last action randomly
    Then the undo functionality should work normally
    And I redo the last action randomly
    Then the redo functionality should work normally
    And I close the document
    Then the document should close successfully

