# Csoport: 138
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
# Teszt: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html

Feature: Spreadsheet Cell Property Formatting for Numbers

Background:
Given a new spreadsheet is created
And numbers are input into selected cells
And the Format Cells dialog is opened to the Numbers tab

Scenario Outline: Verify Negative Numbers Red formatting
Given the category is <category>
Then the Negative numbers red check box is <state>
When I set category to <category>
And I toggle Negative numbers red to <action>
Then the negative numbers should display in <color>

Examples:
| category | state | action | color |
| General | disabled | N/A | default |
| Number | enabled | checked | red |
| Percent | enabled | checked | red |
| Currency | enabled | checked | red |
| Number | enabled | unchecked | default |
| Percent | enabled | unchecked | default |
| Currency | enabled | unchecked | default |

Scenario Outline: Verify Thousands separator formatting
Given the category is <category>
Then the Thousands separator check box is <state>
When I set category to <category>
And I toggle Thousands separator to <action>
Then the thousands separator is <visibility>

Examples:
| category | state | action | visibility |
| General | disabled | N/A | hidden |
| Number | enabled | checked | visible |
| Percent | enabled | checked | visible |
| Currency | enabled | checked | visible |

Scenario: Undo and Redo functionality
When I modify cell properties
And I perform undo operations
And I perform redo operations
Then the operations should be applied correctly

Scenario: Persistence of formatting
When I save and close the file
And I open the file
Then the cell properties should be preserved correctly
