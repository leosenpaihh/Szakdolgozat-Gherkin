# Cluster: 154
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Document Index and Table Insertion

  Background:
    Given I have a New Text Document

  Scenario Outline: Inserting Index and Table dialog
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    And I click 'Insert-)Indexes and Tables-)Indexes and Tables...'
    Then the Insert Index/Table dialog should pop up
    And I check on the Preview check box
    Then it should display the expected results
    And I check the Level 2-10
    Then it should be the same as the previous step

  Examples:
    | Expected Results                 |
    | Assign correctly.                |
    | Character Style's default value should be: |