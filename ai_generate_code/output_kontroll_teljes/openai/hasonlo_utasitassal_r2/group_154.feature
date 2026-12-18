# Csoport: 154
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html

Feature: Insert Index and Table dialog

  Background:
    Given I have a New Text Document

  Scenario Outline: Validate Insert Index and Table dialog
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    And I click "<insert_action>" 
    Then "<check_output>" should appear
    And I check "<check_structure>"
    Then "<level_check>" should match step <step_number>

  Examples:
    | insert_action                                        | check_output                               | check_structure           | level_check          | step_number |
    | 'Insert-)Index and Tables-)Indexes and Tables...'   | Insert Index/Table dialog pop up.        | Preview check box        | Level 2-10          | 4           |
    | 'Indexes and Tables...'                             | Insert Index/Table dialog pop up.        | LS and LE tokens        | Level 2-10          | 5           |
