# Cluster: 62
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Verify height of pull down lists in UI elements

Background:
Given Asian languages support is enabled

Scenario Outline: Verify height of pull down lists in Format Cells dialog
Given I have a spreadsheet document
And I open the Format Cells dialog
When I navigate to the <tab_page> tab
Then the pull down list <list_name> should have a height of <expected_height> rows

Examples:
| tab_page     | list_name      | expected_height |
| Font         | Font           | 7               |
| Font         | Size           | 7               |
| Font         | Language       | 7               |
| Font Effects | Underlining    | 7               |
| Alignment    | Vertical       | 4               |

Scenario: Verify height of pull down lists in Text properties sidebar
Given I have a spreadsheet document
When I open the Text properties sidebar
Then all pull down lists should have the correct height and scroll bar behavior