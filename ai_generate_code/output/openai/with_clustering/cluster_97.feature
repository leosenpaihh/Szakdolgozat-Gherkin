# Cluster: 97
# AI: OPENAI
# Tesztesetek száma: 6

Feature: TOC Settings Verification

  Background:
    Given Download sample file locally.

  Scenario Outline: Verify TOC can be loaded, exported to DOC and ODT
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word <version>
    Then - TOC in AOO is same as that in MS Word <version>
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file
    And Start AOO and open the new saved DOC file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word <version>
    Then - TOC in AOO is same as that in MS Word <version>
    When Reopen the new saved DOC file in MS Word <version>
    Then - TOC display well, same as original doc file in MS Word <version>
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word <version>

  Examples:
    | version   | test_case                                          |
    | 2003     | AOOTest-76_TOCSettings-MaxOutlineLevels.html     |
    | 2003     | AOOTest-73_TOCSettings-TOCCrossPage.html         |
    | 2003     | AOOTest-74_TOCSettings-TOCCrossColumn.html       |
    | 2003     | AOOTest-75_TOCSettings-OneTOCEntry.html          |
    | 2010     | AOOTest-181_TOC-Compatibility-MS2010.html         |
    | 2003     | AOOTest-182_TOC-Compatibility-OldOpenOffice.html  |