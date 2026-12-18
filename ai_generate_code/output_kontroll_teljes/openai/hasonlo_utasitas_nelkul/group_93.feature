# Csoport: 93
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Table of Contents Functionality

  Background:
    Given a new text document

  Scenario: Create Table of Contents with Heading Styles
    When I input 10 paragraphs and apply Heading 1-10 style to them for each paragraph
    And I select menu Insert -> Indexes and Tables -> Indexes and Tables
    Then the Indexes and Tables dialog pops up
    When I input a title for the TOC, select Table of Contents from Type combo box, and check off Protected against manual changes
    Then the TOC is inserted with 10 levels and I can modify the text of the TOC
    When I reopen the Indexes and Tables dialog by editing the TOC and check on Protected against manual changes and set Evaluate to level to 5
    Then I could not modify the TOC content

  Scenario: Create Table of Contents from Index Marks
    When I input 3 paragraphs and create entries for paragraph 1*3 by Insert -> Indexes and Tables -> Entries, selecting Table of Content and Level
    And I select menu Insert -> Indexes and Tables -> Indexes and Tables -> Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I check off Index marks
    Then the TOC is inserted and paragraph 1*3 are not in the TOC
    When I reopen the Indexes and Tables dialog by editing the TOC and check on Index marks
    Then the TOC is inserted and paragraph 1*3 are in the TOC

  Scenario: Create Table of Contents from Outline
    When I input 3 paragraphs and apply Heading 1-3 style to them for each paragraph
    And I select menu Insert -> Indexes and Tables -> Indexes and Tables in Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I check off Outline
    Then the TOC is inserted and 3 paragraphs are not in the TOC
    When I reopen the Indexes and Tables dialog by editing the TOC and check on Outline
    Then the TOC is inserted and 3 paragraphs are in the TOC
