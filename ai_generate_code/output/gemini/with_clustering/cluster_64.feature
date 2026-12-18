# Cluster: 64
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 64
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-804_Edit_paragraph_Alignment.html
Feature: Edit paragraph alignment

  Scenario: Edit paragraph alignment in text document
    Given I launch Apache OpenOffice and create a new text document
    And I input a paragraph
    When I change the paragraph alignment using the icon button in the Context Sensitive toolbar
    Then the alignment should change successfully
    And I undo the change
    Then the undo action should work normally
    And I redo the change
    Then the redo action should work normally
    When I set the paragraph style to "Bullet 1" or "Heading 2"
    Then the style should be set successfully
    When I change the paragraph alignment using shortcut keys
    Then the alignment should change successfully
    And I undo the change
    Then the undo action should work normally
    And I redo the change
    Then the redo action should work normally
    When I set paragraph properties including Indent, Numbering Style, Borders, and Background
    Then the properties should be set successfully
    When I change the paragraph alignment using the Paragraph Properties alignment dialog
    Then the alignment should change successfully
    And I undo the change
    Then the undo action should work normally
    And I redo the change
    Then the redo action should work normally
    Then I close the document

