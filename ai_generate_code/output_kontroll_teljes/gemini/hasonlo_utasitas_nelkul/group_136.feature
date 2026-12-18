# Csoport: 136
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html

Feature: Table of Contents navigation

  Scenario: Default jumping TOC - Save and open
    Given a new text document with two pages
    And input two paragraphs on page 1 and two paragraphs on page 2
    And assign the first paragraph to Heading 1 and the second paragraph to Heading 2 on both pages
    When I insert a default Index and Table
    And I save the document
    And I reopen the document
    And I move the mouse to the third TOC item
    And I hold the Ctrl key and click the third TOC item
    Then the application jumps to the first paragraph of page 2

  Scenario: Default jumping TOC - Ctrl+Click functionality in multi-pages
    Given a new text document with two pages
    And input two paragraphs on page 1 and two paragraphs on page 2
    And assign the first paragraph to Heading 1 and the second paragraph to Heading 2 on both pages
    When I insert a default Index and Table
    And I move the mouse to the third TOC item
    And I hold the Ctrl key and click the third TOC item
    Then the application jumps to the first paragraph of page 2
    And I move the mouse to the fourth TOC item
    And I click the fourth TOC item without the Ctrl key
    Then no jumping occurs
    And I hold the Ctrl key and click the fourth TOC item
    Then the application jumps to the second paragraph of page 2
