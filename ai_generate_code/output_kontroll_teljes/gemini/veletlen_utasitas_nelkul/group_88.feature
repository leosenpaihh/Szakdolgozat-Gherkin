# Csoport: 88
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html

Feature: Chart Legend Position and Size AutoFit

Scenario: Verify chart legend position and size auto-fit behavior
Given a new text document
And a chart is created in the document
When I select the legend inside the chart
And I right click on the legend
Then the item Position and Size is available in the context menu
When I choose the item Position and Size
Then the Position and Size dialog is displayed
When I change the Base Point to bottom-left
And I change Position Y to 0
And I change Position X to 0
Then the Position Y value is 0.62
And the Position X value is 0.81
When I change the Base Point to middle-center
Then the Position Y value is 0.31
When I change Position Y to 100
And I change Position X to 100
Then the Position Y value is 3.23
And the Position X value is 5.90
When I press the Cancel button
Then the dialog is closed

Feature: Adjust XY Scatter Chart Type

Scenario: Verify XY Scatter chart type configuration
Given a new spreadsheet document with data
| Item | Units | Counts | Total |
| Binders | $3.00 | 38 | $114.00 |
| Desk | $5.00 | 47 | $235.00 |
| PEN | $8.00 | 34 | $272.00 |
| Pen Sets | $12.00 | 15 | $180.00 |
| Pencils | $1.00 | 55 | $55.00 |
When I select the data range
And I insert a chart and click Finish
And I enter chart edit mode
And I click Layout then Chart Type
Then the Chart Type dialog is displayed
When I check XY(Scatter) in the left panel
Then XY(Scatter) type is displayed in the right panel
When I select a type in the type list
Then the chart changes to the selected XY(Scatter) type
When I check Smooth lines and click Properties
Then the Smooth Lines dialog is displayed
When I check Cubic spline or B-Spline
And I adjust Resolution and Data points order
And I click OK
Then the Smooth lines properties are saved
When I toggle the Sort by X values option
Then the chart updates to the new setting
When I click OK
And I save and close the document
And I re-open the document
Then the chart setting is preserved
