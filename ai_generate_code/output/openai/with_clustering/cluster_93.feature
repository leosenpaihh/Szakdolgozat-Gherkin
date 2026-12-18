# Cluster: 93
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Table of Contents Functionality

  Background:
    Given a new text document

  Scenario Outline: Inserting Table of Contents
    When <action>
    Then <result>
    
  Examples:
    | action                                                                                                         | result                                                                  |
    | Input 10 paragraphs, apply Heading 1-10 style to them for each paragraph.                                    | Indexes and Tables dialog pops up                                       |
    | Select menu Insert-)Indexes and Tables-)Indexes and Tables                                                   | TOC is inserted, 10 levels, and you can modify the text of the TOC    |
    | Reopen Indexes and Tables dialog by editing the TOC, check on Protected against manual changes, set Evaluate to level to 5, OK | You could not modify the TOC content.                                  |
    
  Scenario Outline: Create TOC from Index Marks
    When <action>
    Then <result>

  Examples:
    | action                                                                                                         | result                                                                  |
    | Input 3 paragraphs, create entries for paragraph 1*3 by Inset-)Indexes and Tables-)Entries, select Table of Content and Level | Indexes and Tables dialog pops up                                       |
    | Select menu Insert-)Indexes and Tables-)Indexes and Tables-)Index/Table tab                                   | TOC is inserted, paragraph 1*3 are not in the TOC                     |
    | Reopen Indexes and Tables dialog by editing the TOC, check on Index marks, OK                                 | TOC is inserted, paragraph 1*3 are in the TOC                         |
    
  Scenario Outline: Create TOC from Outline
    When <action>
    Then <result>
    
  Examples:
    | action                                                                                                         | result                                                                  |
    | Input 3 paragraphs, apply Heading 1-3 style to them for each paragraph.                                      | Indexes and Tables dialog pops up                                       |
    | Select menu Insert-)Indexes and Tables-)Indexes and Tables in Index/Table tab                                 | TOC is inserted, 3 paragraphs are not in the TOC                      |
    | Reopen Indexes and Tables dialog by editing the TOC, check on Outline, OK                                   | TOC is inserted, 3 paragraphs are in the TOC                          |