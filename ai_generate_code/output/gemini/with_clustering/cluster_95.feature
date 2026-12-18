# Cluster: 95
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Validity Data Range Selection

Background:
Given the application is launched
And a new spreadsheet document is created
When the user opens the Validity dialog
And the user switches to the Criteria tab
And selects Cell range from the Allow dropdown
And puts mouse focus into the Value field

Scenario Outline: Select cell range in Validity dialog
Given the Validity-Reference dialog is displayed as a modeless dialog
When the user clicks and drags over a target cell range "<range>"
Then the hover indicator shows as a red solid line
When the user releases the mouse button
Then the hover indicator shows as a blue solid line
And the user switches back to the Validity dialog
And clicks the OK button
Then a message box pops up

Examples:
| range |
| $A.$C$12:$E$15 |

Scenario: Perform multiple cell range selections
Given the Validity-Reference dialog is displayed as a modeless dialog
When the user clicks and drags over target cell range "$A.$C$12:$E$15"
Then the hover indicator shows as a red solid line
When the user releases the mouse button
Then the hover indicator shows as a blue solid line
When the user clicks and drags over target cell range "$A.$H$8:$I$11"
Then the hover indicator shows as a red solid line
When the user releases the mouse button
Then the hover indicator shows as a blue solid line