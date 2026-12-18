# Csoport: 5
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html

Feature: Verify Table of Contents (TOC) functionality in AOO

  Background:
    Given the user has downloaded the sample file locally

  Scenario Outline: Verify TOC entries in AOO match with MS Word 2003
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as <format>
    Then Save as successfully
    When Close the new saved <format> file
    And Repeat step 1, 2 for the new saved <format> file in AOO
    Then same result as corresponding steps
    When Reopen the new saved <format> file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as <save_format> format
    And Close and reopen the new saved <save_format> file in AOO
    Then - TOC in AOO is same as that in MS Word 2003
    And Repeat above steps for all sample files
    Then ditto

  Examples:
    | format | save_format |
    | DOC    | ODT         |
    | ODT    | ODT         |

  Scenario Outline: Verify TOC entries in AOO for TC fields
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as <format>
    Then Save as successfully
    When Close the the new saved <format> file
    And Repeat step 1, 2 for the new saved <format> file in AOO
    Then same result as corresponding steps
    When Reopen the new saved <format> file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as <save_format> format
    And Close and reopen the new saved <save_format> file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Examples:
    | format | save_format |
    | DOC    | ODT         |
    | ODT    | ODT         | 

  Scenario Outline: Verify TOC entries in AOO for Outline-level Formatting
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as <format>
    Then Save as successfully
    When Close the the new saved <format> file
    And Repeat step 1, 2 for the new saved <format> file in AOO
    Then same result as corresponding steps
    When Reopen the new saved <format> file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as <save_format> format
    And Close and reopen the new saved <save_format> file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Examples:
    | format | save_format |
    | DOC    | ODT         |
    | ODT    | ODT         |

  Scenario Outline: Verify TOC entries in AOO for Custom Heading Styles
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as <format>
    Then Save as successfully
    When Close the the new saved <format> file
    And Repeat step 1, 2 for the new saved <format> file in AOO
    Then same result as corresponding steps
    When Reopen the new saved <format> file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as <save_format> format
    And Close and reopen the new saved <save_format> file in AOO
    Then - TOC in AOO is same as that in MS Word 2003
    And Repeat above steps for other attached sample files
    Then ditto

  Examples:
    | format | save_format |
    | DOC    | ODT         |
    | ODT    | ODT         |
