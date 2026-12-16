# Cluster: 31
# AI: GEMINI
# Tesztesetek száma: 2

Feature: List Style Paragraph Style Integration

  Background:
    Given I launch Apache OpenOffice and create a new writer document

  Scenario Outline: Verify list style with added paragraph style export and import
    Given I input some text and enable style list by "F11"
    And I switch to "Numbering styles" type and select "<list_style>"
    When I click "Modify..." button to open "Numbering styles" dialog
    And I switch to "options" tab and select "<level>"
    Then the "paragraph style" becomes enabled
    When I select "<paragraph_style>" and click "ok" button
    And I switch to "paragraph styles" in style type box
    And I apply the selected "<paragraph_style>" to the text
    And I save to odt file and reopen it with AOO
    Then the paragraph style setting should match the configuration

    Examples:
      | list_style        | level   | paragraph_style |
      | Numbering list 4  | level 8 | heading2        |
      | Numbering list 5  | level 10| index           |