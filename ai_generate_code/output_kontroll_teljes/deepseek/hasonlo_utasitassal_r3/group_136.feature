# Csoport: 136
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html

Feature: Default jumping TOC Ctrl+Click navigation

  Background:
    Given a New Text Document with two pages
    And two paragraphs in page 1 and two paragraphs in page 2
    And the first paragraph assigned to Heading 1 style and the second to Heading 2 style for both pages
    And the Index/Table dialog has been opened via Insert > Indexes and Tables > Indexes and Tables
    And a default Index and Table has been inserted by clicking OK
    And the document has been saved and reopened

  Scenario: Ctrl+Click jumps to first paragraph of page 2 from third TOC item
    When the mouse is moved on the third TOC item
    And the Ctrl key is pressed and any part of the third item is clicked
    Then it should jump to the first paragraph of page 2

  Scenario Outline: Ctrl+Click navigation behaviors on TOC items
    When the mouse is moved on the <toc_item> TOC item
    And the <modifier> is used to click any part of the <toc_item> item
    Then <expected_result>

    Examples:
      | toc_item | modifier     | expected_result                                      |
      | third    | Ctrl key     | it should jump to the first paragraph of page 2      |
      | fourth   | no key       | no jumping should happen                             |
      | fourth   | Ctrl key     | it should jump to the second paragraph of page 2     |
