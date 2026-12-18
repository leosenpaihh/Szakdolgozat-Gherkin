# Csoport: 93
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Table of Contents Functionality

  Background:
    Given a new text document is created

  Scenario Outline: Inserting a Table of Contents
    When <input_paragraphs>
    And select menu Insert-)Indexes and Tables-)Indexes and Tables
    Then Indexes and Tables dialog pops up
    When <check_option>
    Then <toc_result>
    When reopen Indexes and Tables dialog by editing the TOC
    And check on <check_option>
    Then <updated_toc_result>

    Examples:
      | input_paragraphs                                            | check_option                       | toc_result                                                 | updated_toc_result                                   |
      | Input 10 paragraphs, apply Heading 1-10 style to them     | Protected against manual changes   | TOC is inserted, 10 levels, and you can modify the text of the TOC |
      | Input 3 paragraphs, create entries for paragraph 1*3      | Index marks                        | TOC is inserted, paragraph 1*3 are not in the TOC       | TOC is inserted, paragraph 1*3 are in the TOC      |
      | Input 3 paragraphs, apply Heading 1-3 style to them       | Outline                            | TOC is inserted, 3 paragraphs are not in the TOC        | TOC is inserted, 3 paragraphs are in the TOC       |
