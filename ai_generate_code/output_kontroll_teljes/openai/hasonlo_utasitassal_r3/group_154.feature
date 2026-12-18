# Csoport: 154
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html

Feature: Insert Index and Table Dialog UI Tests

  Background:
    Given I have a New Text Document

  Scenario Outline: Verify Insert Index and Table dialog
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    Then the assignment should be correct
    When I click 'Insert-)Indexes and Tables-)Indexes and Tables...'
    Then the Insert Index/Table dialog should pop up
    When I check on the Preview check box
    Then the preview should be displayed
    And I check the Level 2-10
    Then it should match the expected results from the previous steps

  Examples:
    | Test Case ID             | Expected Result                                                |
    | AOOTest-656_Default      | Preview check box is checked correctly                        |
    | AOOTest-655_Default      | Character Style's default value should be displayed correctly  |
