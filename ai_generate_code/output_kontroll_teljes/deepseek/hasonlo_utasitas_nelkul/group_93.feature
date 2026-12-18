# Csoport: 93
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Table of Contents

  Scenario: TOC Type and Protected Against Manual Changes
    Given a new text document is open
    When I input 10 paragraphs and apply Heading 1-10 style to each paragraph
    And I select Insert > Indexes and Tables > Indexes and Tables
    Then the Indexes and Tables dialog pops up
    When I input a title for the TOC
    And I select Table of Contents from the Type combo box
    And I check off Protected against manual changes
    And I click OK
    Then the TOC is inserted with 10 levels
    And I can modify the text of the TOC
    When I reopen the Indexes and Tables dialog by editing the TOC
    And I check on Protected against manual changes
    And I set Evaluate to level to 5
    And I click OK
    Then I could not modify the TOC content

  Scenario: TOC Created from Index Marks
    Given a new text document is open
    When I input 3 paragraphs and create entries for paragraph 1*3 by Insert > Indexes and Tables > Entries
    And I select Table of Content and Level
    And I select Insert > Indexes and Tables > Indexes and Tables > Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I check off Index marks and click OK
    Then the TOC is inserted
    And paragraph 1*3 are not in the TOC
    When I reopen the Indexes and Tables dialog by editing the TOC
    And I check on Index marks and click OK
    Then the TOC is inserted
    And paragraph 1*3 are in the TOC

  Scenario: TOC Created from Outline
    Given a new text document is open
    When I input 3 paragraphs and apply Heading 1-3 style to each paragraph
    And I select Insert > Indexes and Tables > Indexes and Tables in Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I check off Outline and click OK
    Then the TOC is inserted
    And 3 paragraphs are not in the TOC
    When I reopen the Indexes and Tables dialog by editing the TOC
    And I check on Outline and click OK
    Then the TOC is inserted
    And 3 paragraphs are in the TOC
