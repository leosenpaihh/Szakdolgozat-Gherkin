# Csoport: 136
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html

Feature: Test Jumping Table of Contents

  Background:
    Given a New Text Document with two pages

  Scenario: Save and open for TOC
    When I input two paragraphs in page 1 and then two paragraphs in page 2
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style for page 1 and page 2
    And I click 'Insert-)Indexes and Tables-)Indexes and Tables...'
    Then the Insert Index/Table dialog should pop up
    And I click the OK button
    Then a default Index and Table should be inserted correctly
    And I save the document
    Then it should save correctly
    And I reopen the document
    Then it should open correctly
    When I move the mouse on the third TOC item
    And I press the Ctrl key and then click any part of the third item
    Then it should jump to the first paragraph of page 2

  Scenario: Ctrl Click will do jumping in multi-pages
    When I input two paragraphs in page 1 and then two paragraphs in page 2
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style for page 1 and page 2
    And I click 'Insert-)Indexes and Tables-)Indexes and Tables...'
    Then the Insert Index/Table dialog should pop up
    And I click the OK button
    Then a default Index and Table should be inserted correctly
    When I move the mouse on the third TOC item
    And I press the Ctrl key and then click any part of the third item
    Then it should jump to the first paragraph of page 2
    When I move the mouse on the fourth TOC item
    And I click any part of the item
    Then there should be no jumping happened
    And I press the Ctrl key and then click any part of the fourth item
    Then it should jump to the second paragraph of page 2
