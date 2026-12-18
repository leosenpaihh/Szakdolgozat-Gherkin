# Csoport: 154
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html

Feature: Table of Contents configuration in Index and Tables dialog

  Background:
    Given a new text document
    And input two paragraphs
    And assign the first paragraph to Heading 1 style
    And assign the second paragraph to Heading 2 style
    When the user clicks Insert then Indexes and Tables then Indexes and Tables

  Scenario: Default preview in Index and Tables dialog
    And check the Preview check box
    Then the Insert Index/Table dialog should appear
    And the preview should display levels 2 to 10

  Scenario: Default Character style for LS and LE tokens
    Then the Insert Index/Table dialog should appear
    And the LS and LE tokens in the Structure of TOC should have default character styles
    And levels 2 to 10 should match the configuration of level 1
