# Cluster: 178
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 178
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-681_Change_numbering_type_for_paragraphs_with_2_numbering_rule_-_with_restart_number.html
Feature: Change numbering type for paragraphs with 2 numbering rule

  Background:
    Given New a Text Document and input 12 paragraphs

  Scenario: Change numbering type and restart number
    When Select from paragraph 1 to paragraph 6
    And from context menu, select Bullets and Numbering
    And Switch to Numbering Type tab, and select a numbering type, click ok
    When Select from paragraph 7 to paragraph 10
    And from context menu, select Bullets and Numbering
    And Switch to Numbering Type tab, and select another
    And In paragraph 4, from context menu, select restart number
    When Select from paragraph 3 to Paragraph 8
    And from context menu, select Bullets and Numbering
    And Switch to Numbering Type tab, and select another new numbering type, click ok
    Then All the selected paragraphs are applied with the new numbering type, value is from 1
    When Press ctrl+z
    Then undo successfully
    When Select Paragraph 3, Paragraph 5, and Paragraph 8 (Cursor is in Paragraph 8)
    And Switch to Numbering Type tab, and select another new numbering type, click ok
    Then Paragraph 3, Paragraph 5, and Paragraph from 7 to Paragraph 10, applied with the new numbering type, value starts from 1
    When Press ctrl+z
    Then undo successfully
    When Select Paragraph 3, Paragraph 5, and Paragraph 8 (Cursor is in Paragraph 3)
    And Switch to Numbering Type tab, and select another new numbering type, click ok
    Then Number for Paragraph 1 to Paragraph 3 is changed using new numbering type, value starts from 1
    When Press ctrl+z
    Then undo successfully
    When Select Paragraph 3, Paragraph 5, and Paragraph 8 (Cursor is in Paragraph 5)
    And Switch to Numbering Type tab, and select another new numbering type, click ok
    Then Number for Paragraph 3 is changed using new numbering type, value is 1

