# Csoport: 37
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Table of Contents management

  Background:
    Given a new text document is opened
    And two paragraphs are entered
    And the first paragraph is assigned Heading 1 style
    And the second paragraph is assigned Heading 2 style
    And the Insert Index and Tables dialog is opened
    And a default Index and Table is inserted

  Scenario: Default TOC insertion
    Then a default Index and Table should be displayed correctly

  Scenario: Update TOC after modifying paragraph style
    When the second paragraph style is changed to Heading 3
    And the TOC is updated via the context menu
    Then the TOC should update correctly
    And the Heading 2 item should be replaced by Heading 3 in the TOC
