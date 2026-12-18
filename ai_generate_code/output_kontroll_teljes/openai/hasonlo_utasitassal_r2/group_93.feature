# Csoport: 93
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Table of Contents Management

  Background:
    Given a new Text Document

  Scenario Outline: Inserting Table of Contents with various methods
    When <action>
    Then <expected_result>
    And <reopen_action>
    Then <reopen_expected_result>

    Examples:
      | action                                                                                                        | expected_result                                                    | reopen_action                                                                                       | reopen_expected_result                                  |
      | Input 10 paragraphs, apply Heading 1-10 style to them for each paragraph.                                   | Indexes and Tables dialog pops up                               | Reopen Indexes and Tables dialog by editing the TOC, check on Protected against manual changes, set Evaluate to level to 5, OK | You could not modify the TOC content.                  |
      | Input 3 paragraphs, create entries for paragraph 1*3 by Insert-)Indexes and Tables-)Entries, select Table of Content and Level | Indexes and Tables dialog pops up                               | Reopen Indexes and Tables dialog by editing the TOC, check on Index marks, OK                      | TOC is inserted, paragraph 1*3 are in the TOC          |
      | Input 3 paragraphs, apply Heading 1-3 style to them for each paragraph.                                   | Indexes and Tables dialog pops up                               | Reopen Indexes and Tables dialog by editing the TOC, check on Outline, OK                          | TOC is inserted, 3 paragraphs are in the TOC           |
