# Csoport: 154
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html

Feature: Index and Table Dialog Functionality

  Background: 
    Given I have a New Text Document

  Scenario: Insert Index and Table dialog
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second Heading 2 style
    Then it should be assigned correctly
    When I click 'Insert-)Index and Tables-)Indexes and Tables...' and check off the preview check box
    Then the Insert Index/Table dialog pop up should appear
    When I check on the Preview check box
    Then it should be:
    When I check the Level 2-10
    Then it should be the same as the previous step

  Scenario: Default Character Style in TOC Structure
    Given I have a New Text Document
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second Heading 2 style
    Then it should be assigned correctly
    When I click 'Insert-)Indexes and Tables-)Indexes and Tables...'
    Then the Insert Index/Table dialog pop up should appear
    When I check the 'LS' and 'LE' tokens in the Structure of TOC
    Then the Character Style's default value should be:
    When I check Level 2-10
    Then it should be the same as the previous step
