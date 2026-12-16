# Cluster: 45
# AI: GEMINI
# Tesztesetek száma: 4

Feature: Extend Text and Cell Properties

Background:
Given a new spreadsheet is created

Scenario Outline: Verify cell property modifications
Given I have input data into a cell and selected it
And I enter the <dialog_name> dialog and activate the <tab_name> tab
When I select a <option> from the <property> list
And I click the OK button
Then the <property> should be applied properly
And I can repeat the selection of different options to see the changes applied

Examples:
| dialog_name | tab_name | property | option |
| Format Cells | Alignment | reference edge | specific edge |
| Format Cells | Font Effects | strikethrough | specific strikethrough |
| Text and Cell Properties | Alignment | horizontal alignment | specific alignment |
| Text and Cell Properties | Alignment | text direction | specific direction |

Scenario Outline: Verify multi-cell range behavior
Given I have a cell range selected containing multiple <property> settings
When I enter the <dialog_name> dialog and activate the <tab_name> tab
Then the <property> field should be blank
When I select a new <option> and click the OK button
Then the <option> should be applied to all selected cells

Examples:
| dialog_name | tab_name | property | option |
| Format Cells | Alignment | reference edge | specific edge |
| Format Cells | Font Effects | strikethrough | specific strikethrough |
| Text and Cell Properties | Alignment | horizontal alignment | specific alignment |
| Text and Cell Properties | Alignment | text direction | specific direction |

Scenario: Verify undo redo and persistence
Given I have applied a cell property and saved the file
When I perform several undo and redo operations
Then the operations should perform properly
When I close and re-open the file
Then the applied properties should be saved properly

Scenario: Verify rotation
Given I have input text into a cell and selected it
And I enter the Format Cells dialog and activate the Alignment tab
And I select an option of reference edge and click OK
When I change text degrees via sidebar or dialog
Then texts should be rotated properly

Scenario: Verify text direction configuration
Given AOO is installed and enabled for complex texts layout
When I navigate to Tools Options Language Settings Languages
And I check Enable for complex texts layout
Then the text direction control should be available in the Alignment tab