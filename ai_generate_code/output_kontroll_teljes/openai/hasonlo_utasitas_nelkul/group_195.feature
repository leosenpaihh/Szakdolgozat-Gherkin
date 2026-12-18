# Csoport: 195
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-78_TOCSettings-ExtraContent.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html

Feature: TOC Settings Test Cases

  Background:
    Given a sample file is downloaded locally

  Scenario: Validate TOC after adding new headings in MS Word
    Given I start AOO and open the sample file
    Then the sample file was opened successfully
    When I check the TOC in the first page, and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then it is saved successfully
    When I close the new saved DOC file
    And I repeat step 1, 2 for the new saved DOC file in AOO
    Then I see the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file was opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

  Scenario: Validate TOC after deleting headings in MS Word
    Given I start AOO and open the sample file
    Then the sample file was opened successfully
    When I check the TOC in the first page, and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then it is saved successfully
    When I close the new saved DOC file
    And I repeat step 1, 2 for the new saved DOC file in AOO
    Then I see the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file was opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
