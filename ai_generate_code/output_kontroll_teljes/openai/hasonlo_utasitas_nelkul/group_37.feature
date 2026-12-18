# Csoport: 37
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Modify Table of Contents in a Document

  Background:
    Given a new text document

  Scenario: Update Table of Contents after modifying paragraph styles
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style
    And I assign the second paragraph to Heading 2 style
    And I click 'Insert-)Index and Tables-)Indexes and Tables...'
    Then an Insert Index/Table dialog should pop up
    And I click the OK button
    Then a default Index and Table should be inserted correctly
    And I change the second paragraph style to Heading 3
    And I right click on the TOC and select Update menu item
    Then the TOC should update correctly
    And the Heading 2 should change to Heading 3 in TOC item

  Scenario: Insert Table of Contents with default settings
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style
    And I assign the second paragraph to Heading 2 style
    And I click 'Insert-)Index and Tables-)Indexes and Tables...'
    Then an Insert Index/Table dialog should pop up
    And I click the OK button
    Then a default Index and Table should be inserted correctly
