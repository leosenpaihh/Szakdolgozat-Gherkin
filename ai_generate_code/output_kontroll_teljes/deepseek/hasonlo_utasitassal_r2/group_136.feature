# Csoport: 136
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html

Feature: Default jumping TOC with Ctrl+Click

  Background:
    Given a new text document with two pages
    And two paragraphs are entered on page 1 and two paragraphs on page 2
    And the first paragraph is assigned Heading 1 style and the second Heading 2 style on page 1 and page 2
    When the user clicks "Insert->Indexes and Tables->Indexes and Tables..."
    Then the Insert Index/Table dialog pops up
    And the user clicks OK
    Then a default Index and Table is inserted correctly

  Scenario: Save, reopen, and Ctrl+Click jumps to TOC item in multi-page document
    When the user saves the document
    Then the document is saved correctly
    When the user reopens the document
    Then the document opens correctly
    And the user moves the mouse over the third TOC item
    And the user presses Ctrl and clicks any part of the third TOC item
    Then it jumps to the first paragraph of page 2

  Scenario: Ctrl+Click jumps and plain click does not jump in multi-page document
    When the user moves the mouse over the third TOC item
    And the user presses Ctrl and clicks any part of the third TOC item
    Then it jumps to the first paragraph of page 2
    When the user moves the mouse over the fourth TOC item
    And the user clicks any part of the fourth TOC item
    Then no jumping happens
    When the user presses Ctrl and clicks any part of the fourth TOC item
    Then it jumps to the second paragraph of page 2
