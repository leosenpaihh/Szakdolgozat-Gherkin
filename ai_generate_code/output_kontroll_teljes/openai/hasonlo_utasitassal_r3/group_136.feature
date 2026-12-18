# Csoport: 136
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html

Feature: Validate Table of Contents Jumping Behavior

  Background:
    Given a New Text Document with two pages

  Scenario Outline: Check jumping functionality in Table of Contents
    When I input two paragraphs in page 1 and then two paragraphs in page 2
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    And I click 'Insert-)Indexes and Tables-)Indexes and Tables...'
    And I click the OK button
    And I move the mouse on the <TOC_item>
    When I press Ctrl key and then click any part of the <TOC_item>
    Then <Expected_Result>

  Examples:
    | TOC_item           | Expected_Result                                      |
    | third TOC item    | It will jump to the first paragraph of page 2.     |
    | fourth TOC item   | It will jump to the second paragraph of page 2.    |
   
  Scenario: Check no jumping functionality in fourth TOC item
    Given a New Text Document with two pages
    When I input two paragraphs in page 1 and then two paragraphs in page 2
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    And I click 'Insert-)Indexes and Tables-)Indexes and Tables...'
    And I click the OK button
    And I move the mouse on the fourth TOC item
    When I click any part of the item
    Then there no jumping happened
    And I press Ctrl key and then click any part of the fourth item
    Then It will jump to the second paragraph of page 2
