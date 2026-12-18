# Cluster: 164
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 164
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-72_TOCSettings.html
Feature: Verify TOC settings consistency with MS Word 2003 in AOO

  Background:
    Given I have downloaded the sample file locally

  Scenario Outline: Loading TOC from MS Word 2003 into AOO
    Given Start AOO and open sample file TOCSettings-1.doc
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as <format> format
    Then Save as successfully
    When Close the new saved <format> file
    And Repeat step 1, 2 for the new saved <format> file in AOO
    Then - Same result as corresponding steps
    When Reopen the new saved <format> file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003

  Examples:
    | format |
    | DOC    |
    | ODT    |

  Scenario: Repeat step 1-7 for additional sample files
    Given Open original sample file TOCSettings-1.doc in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

