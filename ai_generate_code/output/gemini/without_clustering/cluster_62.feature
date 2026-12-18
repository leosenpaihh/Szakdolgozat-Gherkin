# Cluster: 62
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
Feature: Height of pull-down lists in text properties

  Background:
    Given a new spreadsheet document
    And Asian languages support is enabled

  Scenario: Verify the height of pull-down lists in Format Cells and Text properties
    Given some text is input into cells
    When the Format Cells dialog is opened
    And the Font tab is selected
    Then the Font pull down lists have a height of 7 rows
    And the Size pull down lists have a height of 7 rows
    And the Language pull down lists have a height of 7 rows
    When the Font Effects tab is selected
    Then the Underlining pull down list has a height of 7 rows
    When the Text properties sidebar is used
    Then all pull down lists have a height of 7 rows with correct scroll bars

# Source: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html
Feature: Height of pull-down lists in Text and Cell properties

Background:
Given the user enables 'Aisan languages support' from 'Tools > Options > Show UI elements for East Asian writings'

Scenario: Verify pull-down list heights in Format Cells dialog
Given the user opens the 'Format Cells' dialog
When the user switches to the 'Font' tab
Then the 'Font' pull-down lists height is 7 rows
And the 'Size' pull-down lists height is 7 rows
And the 'Language' pull-down lists height is 7 rows
When the user switches to the 'Font Effects' tab
Then the 'Underlining' pull-down list height is 7 rows
When the user switches to the 'Alignment' tab
Then the 'Vertical' pull-down list height is 4 rows

Scenario: Verify pull-down list heights in Text properties sidebar
When the user checks the 'Text properties' sidebar pull-down lists
Then all pull-down list heights and scroll bars are displayed correctly

Scenario: Platform specific exceptions for Linux
Given the platform is Linux
Then the 'Font' and 'Size' pull-down lists are skipped

