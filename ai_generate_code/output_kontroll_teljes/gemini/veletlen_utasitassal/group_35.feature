# Csoport: 35
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-747_Adjust_chart_Chart_type_Stock.html

Feature: Chart Context Menu and Type Modification

Background:
Given a new spreadsheet document is created
And some data is input into the document
And a chart is created based on the data

Scenario: Verify chart wall context menu functionality
Given all chart elements are enabled
When I select the chart wall
And I right click the mouse
Then the context menu should display
When I select "Format Wall"
Then the "Chart Wall" dialog should pop up
When I apply settings in the "Chart Wall" dialog and click OK
Then the settings should be applied to the chart wall correctly
When I select the chart wall
And I right click the mouse
And I select "Position and Size"
Then the "Position and Size" dialog should pop up
When I make changes and click OK
Then the settings should be applied correctly
When I select the chart wall
And I right click the mouse
And I select "Create/Delete Axes"
Then the "Insert Title" dialog should pop up
When I toggle axes checkboxes and click OK
Then the settings should be applied
When I select the chart wall
And I right click the mouse
And I select "Chart Type"
Then the "Chart Type" dialog should pop up
When I change the chart type and click OK
Then the chart type should be updated correctly

Scenario Outline: Adjust chart to Stock type
Given I am in chart edit mode
When I click "Layout" then "Chart Type"
Then the "Chart Type" dialog should pop up
When I select "Stock" in the left panel
Then "Stock" types should be displayed in the right panel
When I select "<StockType>" in the type list
Then the chart should change to the selected stock type
When I click OK
And I save and close the document
And I re-open the document
Then the chart settings should be preserved

Examples:
| StockType |
| Stock 1 |
| Stock 2 |
| Stock 3 |
| Stock 4 |
