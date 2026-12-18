# Cluster: 62
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
Feature: Misc Usability Enhancements for Pull Down Lists

  Background:
    Given the user has enabled 'Aisan languages support'
  
  Scenario: Validate height of pull down lists in Font and Font Effects tab
    When the user inputs some texts and opens the 'Format Cells' dialog
    And the user switches to the 'Font' tab page
    Then the height of the 2 'Font' pull down lists should be 7 rows
    And the height of the 2 'Size' pull down lists should be 7 rows
    And the height of the 2 'Language' pull down lists should be 7 rows
    When the user switches to the 'Font Effects' tab page
    Then the height of the 'Underlining' pull down list should be 7 rows

  Scenario: Validate height of pull down lists in Text properties sidebar
    When the user repeats the checks with the 'Text properties' sidebar
    Then all pull down lists' height and scroll bar should be right

# Source: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html
Feature: Misc Usability Enhancements for Pull-down Lists

  Background:
    Given the user has enabled "Asian languages support" from "Tools -> Options -> Show UI elements for East Asian writings"

  Scenario: Check height of pull-down lists in various tabs
    When the user opens the "Format Cells" dialog
    And the user switches to the "Font" tab page
    Then the height of the 2 "Font" pull-down lists should be 7 rows
    And the height of the 2 "Size" pull-down lists should be 7 rows
    And the height of the 2 "Language" pull-down lists should be 7 rows
    When the user switches to the "Font Effects" tab page
    Then the height of the "Underlining" pull-down list should be 7 rows
    When the user switches to the "Alignment" tab page
    Then the height of the "Vertical" pull-down list should be 4 rows
    When the user repeats the checks with the "Text properties" sidebar
    Then all pull-down lists' height and scroll bar should be correct

  Scenario: Handle platform-specific notes
    Given the user is on a Linux platform
    Then the "Font" and "Size" should not be pull-down lists and should be skipped

