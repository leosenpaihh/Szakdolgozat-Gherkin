# Cluster: 182
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Apache OpenOffice Document Format and Locale Compatibility

Background:
  Given AOO is open

Scenario Outline: Verify document format persistence and content consistency
  Given I have a new writer document
  When I save the document as "<format>"
  And I close and reopen the document
  Then the "<content_check>" should be consistent
  And I close AOO

Examples:
  | format | content_check |
  | odt    | locale        |
  | doc    | locale        |
  | odt    | pure text hyperlink |
  | doc    | pure text hyperlink |