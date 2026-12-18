# Csoport: 62
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html

Feature: Verification of pull-down list heights in text and cell properties

  Background:
    Given Asian languages support is enabled

  Scenario Outline: Verify pull-down list heights in Format Cells dialog
    Given I open the Format Cells dialog
    When I switch to the "<tab_name>" tab
    Then the pull-down list "<list_name>" should have a height of <expected_rows> rows

    Examples:
      | tab_name     | list_name   | expected_rows |
      | Font         | Font        | 7             |
      | Font         | Size        | 7             |
      | Font         | Language    | 7             |
      | Font Effects | Underlining | 7             |
      | Alignment    | Vertical    | 4             |

  Scenario: Verify pull-down list heights in the Text properties sidebar
    Given I have input text and opened the Text properties sidebar
    Then all pull-down lists in the Text properties sidebar should have the correct height and scroll bar behavior
