# Cluster: 59
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 59
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-806_Edit_paragraph_styles.html
Feature: Edit paragraph styles

  Scenario: Change and undo/redo paragraph styles
    Given I launch OpenOffice and create a new text document
    When I input a paragraph
    And I change the style of the paragraph to "Bullet 1" via the Style List Paragraph dialog
    Then the paragraph should display with the "Bullet 1" style
    When I change the style of the paragraph to the following styles:
      | Style              |
      | Bullet 2           |
      | Default Text       |
      | First Line Indent  |
      | Heading 1          |
      | Heading 2          |
      | Numbering List 1   |
      | Text Body Indent   |
      | Text Body Single   |
      | Title              |
    Then the style of the paragraph should change correctly for each value
    When I perform undo several times
    And I perform redo several times
    Then the operations should be undone and redone correctly

