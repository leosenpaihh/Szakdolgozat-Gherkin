# Csoport: 62
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html

Feature: Height of Pull-down Lists in Text and Cell Properties

  Background:
    Given Aisan languages support is enabled

  Scenario Outline: Verify height of pull down lists
    When I open the 'Format Cells' dialog
    And I switch to '<tab>' tab page
    And I check '<list>' pull down list
    Then the height of the pull down list is <height> row

  Examples:
    | tab            | list             | height |
    | Font           | Font             | 7     |
    | Font           | Size             | 7     |
    | Font           | Language         | 7     |
    | Font Effects   | Underlining      | 7     |
    | Alignment      | Vertical         | 4     |

  Scenario: Validate pull down lists in Text properties sidebar
    When I repeat the steps for the 'Text properties' sidebar
    Then all pull down lists' height and scroll bar are right

  Scenario: Notes for Linux platform
    Given I am on a Linux platform
    Then I skip checking the 'Font' and 'Size' pull down lists
