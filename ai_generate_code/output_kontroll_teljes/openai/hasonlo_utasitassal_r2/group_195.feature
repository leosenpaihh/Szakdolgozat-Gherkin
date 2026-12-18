# Csoport: 195
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-78_TOCSettings-ExtraContent.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html

Feature: TOC Settings Verification

  Background:
    Given a sample file is available for testing

  Scenario Outline: Verify TOC behavior with different paragraph modifications
    When I start AOO and open the sample file
    Then the sample file should be opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    When I save the file as <format>
    Then the file should be saved successfully
    When I close the saved file and repeat the previous steps for the new saved file in AOO
    Then the same result should be observed as corresponding steps
    When I reopen the new saved file in MS Word 2003
    Then the TOC should display well, same as the original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file should be opened successfully
    When I save it as ODT format and close and reopen the new saved ODT file in AOO
    Then the TOC in AOO should be the same as that in MS Word 2003

  Examples:
    | format |
    | DOC    |
    | ODT    |
