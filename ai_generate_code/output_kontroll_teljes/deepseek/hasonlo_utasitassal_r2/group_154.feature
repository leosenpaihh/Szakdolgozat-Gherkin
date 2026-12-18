# Csoport: 154
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html

Feature: Default jumping TOC in Index and Table dialog

  Background:
    Given a new text document is open

  Scenario: Insert Index and Table dialog UI with preview checkbox
    Given two paragraphs are input
    And the first paragraph is assigned Heading 1 style
    And the second paragraph is assigned Heading 2 style
    When the user clicks Insert - Indexes and Tables - Indexes and Tables
    Then the Insert Index/Table dialog pops up
    When the Preview checkbox is checked
    Then the preview is displayed correctly
    When Level 2-10 is checked
    Then it is the same as the previous step

  Scenario: Default character style in TOC structure
    Given two paragraphs are input
    And the first paragraph is assigned Heading 1 style
    And the second paragraph is assigned Heading 2 style
    When the user clicks Insert - Indexes and Tables - Indexes and Tables
    Then the Insert Index/Table dialog pops up
    When the LS and LE tokens are checked in the Structure of TOC
    Then the Character Style default value is correct
    When Level 2-10 is checked
    Then it is the same as the previous step
