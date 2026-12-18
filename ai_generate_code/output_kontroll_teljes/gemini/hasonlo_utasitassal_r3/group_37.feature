# Csoport: 37
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Table of Contents management in text documents

  Background:
    Given a new text document is opened
    And two paragraphs are input
    And the first paragraph is assigned to "Heading 1" style
    And the second paragraph is assigned to "Heading 2" style
    And the "Insert > Index and Tables > Indexes and Tables" dialog is opened
    And the default Index and Table is inserted

  Scenario: Modify the TOC and update it
    When the second paragraph style is changed to "Heading 3"
    And the TOC is right-clicked and "Update" is selected
    Then the TOC updates correctly
    And the "Heading 2" item in the TOC changes to "Heading 3"

  Scenario: Insert TOC with default settings
    Then a default Index and Table is displayed in the document
