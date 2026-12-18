# Csoport: 195
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-78_TOCSettings-ExtraContent.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html

Feature: TOC Settings

  Background:
    Given a sample file has been downloaded locally

  Scenario: TOC with extra content after adding new heading paragraphs
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    And the TOC on the first page matches that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved successfully
    When the new saved DOC file is closed and reopened in AOO
    Then the TOC matches that in MS Word 2003
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and matches the original document
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed and reopened in AOO
    Then the TOC in AOO matches that in MS Word 2003

  Scenario: TOC with deleted content after removing heading paragraphs
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    And the TOC on the first page matches that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved successfully
    When the new saved DOC file is closed and reopened in AOO
    Then the TOC matches that in MS Word 2003
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and matches the original document
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed and reopened in AOO
    Then the TOC in AOO matches that in MS Word 2003
