# Csoport: 62
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html

Feature: Verify height of pull-down lists in text and cell properties

Background:
Given Asian language support is enabled

Scenario Outline: Verify height of pull-down lists in Format Cells dialog and sidebar
Given I have created a new spreadsheet document
When I open the <context>
And I navigate to the <tab> tab page
Then the <pull_down_list> pull-down list should have a height of <expected_height> rows
And the pull-down list height and scroll bar should be correct in the Text properties sidebar

Examples:
| context | tab | pull_down_list | expected_height |
| Format Cells dialog | Font | Font | 7 |
| Format Cells dialog | Font | Size | 7 |
| Format Cells dialog | Font | Language | 7 |
| Format Cells dialog | Font Effects | Underlining | 7 |
| Format Cells dialog | Alignment | Vertical | 4 |
