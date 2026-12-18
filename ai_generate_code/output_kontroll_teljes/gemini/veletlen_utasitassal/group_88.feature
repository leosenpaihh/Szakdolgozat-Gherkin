# Csoport: 88
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html

Feature: Writer Chart Legend and XY Scatter Chart Management

Background:
  Given a new document is opened

Scenario: Verify chart legend position and size auto-fit
  Given a chart is created in the document
  And the legend inside the chart is selected
  When I right click on the legend
  And I choose the Position and Size option
  Then the Position and Size dialog is displayed
  When I change the Base Point to bottom-left
  And I set Position Y to 0
  Then the value of Position Y is updated to 0.62
  And I set Position X to 0
  Then the value of Position X is updated to 0.81
  When I change the Base Point to middle-center
  Then the value of Position Y is updated to 0.31
  When I set Position Y to 100
  Then the value of Position Y is updated to 3.23
  When I set Position X to 100
  Then the value of Position X is updated to 5.90
  And I press the Cancel button
  Then the dialog is closed

Scenario Outline: Adjust XY Scatter chart properties
  Given a spreadsheet document with chart data exists
  And a chart is created from the selected range
  And the chart is in edit mode
  When I click Layout then Chart Type
  Then the Chart Type dialog is displayed
  When I check XY Scatter in the left panel
  Then XY Scatter type is displayed in the right panel
  When I select the type <type>
  Then the chart changes to the selected type
  When I check Smooth lines and click Properties
  Then the Smooth lines dialog is displayed
  When I select <line_type> and adjust resolution
  And I click OK
  Then the smooth lines properties are saved
  When I toggle Sort by X values
  Then the chart updates accordingly
  When I click OK and save the document
  And I re-open the document
  Then the chart settings are preserved

Examples:
| type              | line_type    |
| XY (Scatter)      | Cubic spline |
| XY (Scatter)      | B-Spline     |
