# Csoport: 136
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html

Feature: Verify Table of Contents Jumping Functionality

  Background:
    Given a new text document with two pages
    When I input two paragraphs on page 1 and two paragraphs on page 2
    And I assign the first paragraph to Heading 1 style and the second paragraph to Heading 2 style for both pages
    And I click 'Insert-)Indexes and Tables-)Indexes and Tables...'
    And I click the OK button
    And a default Index and Table is inserted correctly

  Scenario Outline: Jumping to paragraphs using Table of Contents
    When I move the mouse over the <toc_item> TOC item
    And I <action> any part of the <toc_item> item
    Then <expected_result>

    Examples:
      | toc_item | action                  | expected_result                                         |
      | third    | press Ctrl key and click| it will jump to the first paragraph of page 2        |
      | third    | click                   | no jumping happens                                     |
      | fourth   | press Ctrl key and click| it will jump to the second paragraph of page 2       |
      | fourth   | click                   | no jumping happens                                     |

  Scenario: Save and reopen document
    When I save the document
    Then it saves correctly
    When I reopen the document
    Then it opens correctly
