# Csoport: 5
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html

Feature: Test Table of Contents (TOC) in AOO

  Background:
    Given Download sample file locally

  Scenario: Validate TC field in TOC
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Scenario: Validate Custom TOC styles
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for all sample files
    Then ditto

  Scenario: Validate Outline-level formatting in TOC
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Scenario: Validate Custom and Built-in Heading styles in TOC
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for other attached sample files
    Then ditto
