# Cluster: 195
# AI: OPENAI
# Tesztesetek száma: 2

Feature: TOC Settings Validation

  Background:
    Given Download sample file locally

  Scenario Outline: Verify TOC consistency with MS Word 2003
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as <format>
    Then Save as successfully
    When Close the new saved <format> file
    And Repeat step 1, 2 for the new saved <format> file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved <format> file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as <new_format>
    And Close and reopen the new saved <new_format> file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Examples:
    | format | new_format |
    | DOC    | ODT       |
    | DOC    | ODT       |