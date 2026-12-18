# Cluster: 182
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Testing Document Localization and Hyperlinks in AOO

  Background:
    Given open AOO

  Scenario Outline: Testing saving and reopening documents to check locale and hyperlinks
    When I create a new writer document
    Then the document should be created successfully
    When I save the document as "<file_type>"
    Then I close and reopen the document to check the "<check_type>"
    And I close AOO

  Examples:
    | file_type | check_type                               |
    | odt       | locale                                   |
    | doc       | locale                                   |
    | odt       | pure text hyperlink                      |
    | doc       | pure text hyperlink                      |