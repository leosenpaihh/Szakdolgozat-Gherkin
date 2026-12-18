# Cluster: 143
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 143
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-805_Edit_paragraph_IndentSpacing.html
Feature: Edit paragraph indentation and spacing properties

Background:
Given I have launched OO
And I have created a new text document
And I have input some paragraphs

Scenario: Apply and Undo/Redo paragraph properties
When I apply indentation settings to the current paragraph via Paragraph Properties Indents and Spacing dialog
Then the indentation properties are correctly applied
When I undo the action
Then the undo works normally
When I redo the action
Then the redo works normally
When I select all paragraphs and apply spacing settings via Paragraph Properties Indents and Spacing dialog
Then the spacing properties are correctly applied
When I undo the action
Then the undo works normally
When I redo the action
Then the redo works normally
When I select all paragraphs and apply line spacing settings via Paragraph Properties Indents and Spacing dialog
Then the line spacing properties are correctly applied
When I undo the action
Then the undo works normally
When I redo the action
Then the redo works normally
When I close the document
Then the document closes successfully

