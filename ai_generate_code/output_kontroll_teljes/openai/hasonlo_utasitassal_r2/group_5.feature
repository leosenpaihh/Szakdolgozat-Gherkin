# Csoport: 5
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html

Feature: Verify Table of Contents (TOC) Functionality in AOO

  Background:
    Given Downloaded sample file locally

  Scenario Outline: Verify TOC functionality for different marking methods
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as <format>
    Then Save as successfully
    When Close the new saved <format> file
    And Repeat steps 1 and 2 for the new saved <format> file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved <format> file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as <new_format> and close
    And Reopen the new saved <new_format> file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    And Repeat above steps for all sample files
    Then ditto

  Examples:
    | format | new_format |
    | DOC    | ODT       |
    | DOC    | ODT       |
    | DOC    | ODT       |
    | DOC    | ODT       |

  Scenario: Verify TOC functionality focusing on TC fields
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file
    And Repeat steps 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close
    And Reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Verify TOC functionality focusing on Outline-level formatting
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file
    And Repeat steps 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close
    And Reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Verify TOC functionality focusing on Custom heading styles and Built-in heading styles
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file
    And Repeat steps 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close
    And Reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    And Repeat above steps for other attached sample files
    Then ditto
