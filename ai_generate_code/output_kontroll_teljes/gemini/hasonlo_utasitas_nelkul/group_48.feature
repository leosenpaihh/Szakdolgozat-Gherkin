# Csoport: 48
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Chart Context Menu Drawing Object

Background:
Given a new spreadsheet document
And I input some data and create a chart
And I add a chart title, grid, and data series

Scenario: Test context menu can work well when selecting a drawing object for Line and Area
Given I insert a drawing object in the chart area
When I select the inserted drawing object and right click
Then a context menu should appear
When I select Line
Then the Line dialog should pop up
When I make changes and click OK
Then the changes should be applied to the shape correctly
When I right click the drawing object again
And I select Area
Then the Area dialog should pop up
When I make changes and click OK
Then the changes should be applied correctly

Scenario: Test context menu can work well when selecting a drawing object for Text and Size
Given I create a drawing object in a new document
And I copy and paste the drawing object into the chart in chart edit mode
When I select the inserted drawing object and right click
Then a context menu should appear
When I select Text Object Properties
Then the text object properties dialog should pop up
When I make changes and click OK
Then the changes should be applied to the shape correctly
When I right click the drawing object again
And I select Position and Size
Then the position and size dialog should pop up
When I make changes and click OK
Then the changes should be applied to the shape correctly
