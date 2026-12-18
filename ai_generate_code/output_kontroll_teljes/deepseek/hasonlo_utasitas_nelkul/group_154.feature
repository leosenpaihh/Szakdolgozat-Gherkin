# Csoport: 154
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html

Feature: Default jumping TOC insert index and table dialog

  Scenario: AOOTest-656 Default jumping TOC Insert index and Table dialog UI
    Given a new text document
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    Then the styles are assigned correctly
    When I click Insert Indexes and Tables Indexes and Tables and check off the preview check box
    Then the Insert Index/Table dialog pops up
    When I check on the Preview check box
    Then the preview should be displayed as expected
    When I check the Level 2-10
    Then it should be the same as step 4

  Scenario: AOOTest-655 Default jumping TOC default Character style
    Given a new text document
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    Then the styles are assigned correctly
    When I click Insert Indexes and Tables Indexes and Tables
    Then the Insert Index/Table dialog pops up
    When I check the LS and LE tokens in the Structure of TOC
    Then the Character Style's default value should be as expected
    When I check Level 2-10
    Then it should be the same as step 5
