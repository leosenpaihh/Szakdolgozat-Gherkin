# Cluster: 143
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 143
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-805_Edit_paragraph_IndentSpacing.html
Feature: Edit paragraph indent and spacing

  Background:
    Given the application is open
    And a new text document is created

  Scenario: Apply indent and spacing properties
    When I input some paragraphs
    And I apply indent to the current paragraph using the Paragraph Properties dialog
    Then the properties are correctly applied
    And I undo the last action
    Then undo works normally
    And I redo the last action
    Then redo works normally
    When I select all paragraphs and apply spacing to paragraphs using the Paragraph Properties dialog
    Then the properties are correctly applied
    And I undo the last action
    Then undo works normally
    And I redo the last action
    Then redo works normally
    When I select all paragraphs and apply line spacing to paragraphs using the Paragraph Properties dialog
    Then the properties are correctly applied
    And I undo the last action
    Then undo works normally
    And I redo the last action
    Then redo works normally
    When I close the document without saving
    Then the document is closed successfully
    And redo works normally

