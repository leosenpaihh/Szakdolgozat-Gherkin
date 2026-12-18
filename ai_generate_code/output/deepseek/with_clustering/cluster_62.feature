# Cluster: 62
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Height of Pull-down Lists in Text and Cell Properties

  Background:
    Given a new spreadsheet document is created
    And 'Asian languages support' is enabled

  Scenario: Check pull-down list heights in Format Cells dialog and Text properties sidebar
    When the 'Format Cells' dialog is opened
    And the 'Font' tab page is selected
    Then the 2 'Font' pull-down lists have a height of 7 rows
    And the 2 'Size' pull-down lists have a height of 7 rows
    And the 2 'Language' pull-down lists have a height of 7 rows
    When the 'Font Effects' tab page is selected
    Then the 'Underlining' pull-down list has a height of 7 rows
    When the 'Alignment' tab page is selected
    Then the 'Vertical' pull-down list has a height of 4 rows
    When steps 4-8 are repeated with the 'Text properties' sidebar
    Then all pull-down lists' height and scroll bar are correct

  Scenario: Check pull-down list heights in Text properties sidebar with text input
    Given some text is input in the spreadsheet
    When the 'Format Cells' dialog is opened
    And the 'Font' tab page is selected
    Then the 2 'Font' pull-down lists have a height of 7 rows
    And the 2 'Size' pull-down lists have a height of 7 rows
    And the 2 'Language' pull-down lists have a height of 7 rows
    When the 'Font Effects' tab page is selected
    Then the 'Underlining' pull-down list has a height of 7 rows
    When steps 4-7 are repeated with the 'Text properties' sidebar
    Then all pull-down lists' height and scroll bar are correct