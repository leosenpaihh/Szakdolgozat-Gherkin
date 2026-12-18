# Cluster: 62
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Misc Usability Enhancements for Pull Down Lists

  Background: 
    Given a new spreadsheet is opened
    And East Asian languages support is enabled

  Scenario Outline: Verify height of pull down lists in the 'Format Cells' dialog
    When I open the 'Format Cells' dialog
    And I switch to the 'Font' tab page
    Then the height of the 'Font' pull down lists is 7 rows
    And the height of the 'Size' pull down lists is 7 rows
    And the height of the 'Language' pull down lists is <language_height> rows
    And I switch to the 'Font Effects' tab page
    Then the height of the 'Underlining' pull down list is 7 rows
    And I switch to the 'Alignment' tab page
    Then the height of the 'Vertical' pull down list is <vertical_height> rows
    And I repeat the process with the 'Text properties' sidebar
    Then all pull down lists' height and scroll bar are correct

  Examples:
    | language_height | vertical_height |
    | 7               | 4               |

  Scenario: Notes for Linux platform
    Given I am using a Linux platform
    Then the 'Font' and 'Size' are not pull down lists and will be skipped