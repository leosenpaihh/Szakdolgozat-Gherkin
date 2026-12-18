# Csoport: 195
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-78_TOCSettings-ExtraContent.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html

Feature: Table of Contents Compatibility with MS Word

  Background:
    Given I have downloaded the sample file locally
    And I start AOO and open the sample file

  Scenario Outline: Verify TOC consistency after document modifications
    When I check the TOC in the first page
    Then the TOC in AOO should match the TOC in MS Word 2003
    When I save the file as "<format>"
    And I close and reopen the saved file in AOO
    Then the TOC in AOO should match the TOC in MS Word 2003
    When I open the saved file in MS Word 2003
    Then the TOC display should match the original document

    Examples:
      | format |
      | DOC    |
      | ODT    |

  Scenario: Verify TOC behavior after adding new heading styles
    Given after TOC has been created in MS Word new paragraphs are applied with Heading styles
    When I start AOO and open the sample file
    Then the TOC in AOO is same as that in MS Word 2003
    And I save it as DOC format
    And I close and repeat the TOC check in AOO with the same result
    And I reopen the new saved DOC file in MS Word 2003 and the TOC displays as the original doc
    And I open the original sample file in AOO writer
    And I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003

  Scenario: Verify TOC behavior after deleting content
    Given after TOC has been created in MS Word paragraphs with Heading styles are deleted
    When I start AOO and open the sample file
    Then the TOC in AOO is same as that in MS Word 2003
    And I save it as DOC format
    And I close and repeat the TOC check in AOO with the same result
    And I reopen the new saved DOC file in MS Word 2003 and the TOC displays as the original doc
    And I open the original sample file in AOO writer
    And I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003
