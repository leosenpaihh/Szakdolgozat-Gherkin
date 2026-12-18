# Csoport: 37
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Table of Contents Functionality

  Scenario: Modify the TOC
    Given a new text document
    And input two paragraphs
    And assign the first paragraph to Heading 1 style
    And assign the second paragraph to Heading 2 style
    When I click Insert, Index and Tables, Indexes and Tables
    Then the Insert Index/Table dialog should pop up
    When I click the OK button
    Then a default Index and Table should be inserted correctly
    When I change the second paragraph style to Heading 3
    And I right click on the TOC and select Update
    Then the TOC should update correctly
    And the Heading 2 should change to Heading 3 in the TOC item

  Scenario: Insert TOC with default settings
    Given a new text document
    And input two paragraphs
    And assign the first paragraph to Heading 1 style
    And assign the second paragraph to Heading 2 style
    When I click Insert, Index and Tables, Indexes and Tables
    Then the Insert Index/Table dialog should pop up
    When I click the OK button
    Then a default Index and Table should be inserted correctly
