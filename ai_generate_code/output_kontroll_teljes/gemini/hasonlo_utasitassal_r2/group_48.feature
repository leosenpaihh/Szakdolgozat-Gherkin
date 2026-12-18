# Csoport: 48
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Chart Context Menu Drawing Object Functionality

Background:
Given a new spreadsheet document
And input data and create a chart
And add chart title, grid, and data series

Scenario Outline: Modify properties of a drawing object in a chart
Given an object is inserted in the chart area
When I right click the object and select <MenuItem>
And I make changes and click OK
Then the changes are applied to the shape correctly

Examples:
| MenuItem |
| Line |
| Area |
| Text Object Properties |
| Position and Size |

Scenario: Copy drawing object from drawing document to chart
Given a new drawing document with a drawing object
When I copy the drawing object to the chart in edit mode
Then the object is pasted correctly
