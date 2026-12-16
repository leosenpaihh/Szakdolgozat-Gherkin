# Cluster: 8
# AI: DEEPSEEK
# Tesztesetek száma: 12

# Source: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
Feature: Adjust chart Chart type Line Smooth lines

Scenario: Set Line chart with smooth lines and verify persistence
Given Applications are launched and a sc document is created with data:
| Item | Units | Counts | Total |
| Binders | $3.00 | 38 | $114.00 |
| Desk | $5.00 | 47 | $235.00 |
| PEN | $8.00 | 34 | $272.00 |
| Pen Sets | $12.00 | 15 | $180.00 |
| Pencils | $1.00 | 55 | $55.00 |
When a range from the data is selected and Insert Chart is clicked
And the Finish button is clicked
Then a chart is created on the selected range
When the chart is double-clicked to enter chart edit mode
And Layout Chart Type is clicked
Then the Chart Type dialog pops up
When Line is checked in the left panel
Then the Line type is displayed in the right panel
When one type is selected in the type list
Then the chart changes to the selected Line type
When the option Smooth lines is checked and the Properties button is clicked
Then the Smooth Lines dialog pops up
When Cubic spline or B-Spline is checked and Resolution and Data points order are adjusted and OK is clicked
Then the Smooth lines properties are saved
When OK is clicked
And the document is saved and closed then re-opened
Then the chart setting is not lost

# Source: AOOTest-742_Adjust_chart_Chart_type_Column_Normal.html
Feature: Adjust chart Chart type Column Normal

Scenario: Change chart type to Column Normal and verify persistence
Given Applications are launched and a sc document is created with data
And the following data is input:
  | Item      | Units | Counts | Total  |
  | Binders   | $3.00 | 38     | $114.00 |
  | Desk      | $5.00 | 47     | $235.00 |
  | PEN       | $8.00 | 34     | $272.00 |
  | Pen Sets  | $12.00| 15     | $180.00 |
  | Pencils   | $1.00 | 55     | $55.00  |
When a range is selected from the data and Insert Chart is clicked
And the Finish button is clicked
Then a chart is created on the selected range
When the chart is double-clicked to enter chart edit mode
And Layout Chart Type is clicked
Then the Chart Type dialog pops up
When Column is checked in the left panel
Then Column type is displayed in the right panel
When one type is selected in the type list
Then the chart changes to the selected normal type
When OK is clicked
And the document is saved and closed then re-opened
Then the chart setting is not lost

# Source: AOOTest-739_Adjust_chart_Chart_type_Bar_Normal.html
Feature: Adjust chart Chart type Bar Normal

  Scenario: Change chart type to Bar Normal and verify persistence
    Given the application is launched
    And a sc document is created with data containing Item, Units, Counts, and Total columns
    When a range is selected from the data and Insert Chart is clicked
    And the Finish button is clicked to create a chart on the selected range
    And the chart is double-clicked to enter chart edit mode
    And Layout Chart Type is clicked
    Then the Chart Type dialog pops up
    When Bar is checked in the left panel
    Then the Bar type is displayed in the right panel
    When one normal type is selected in the type list
    Then the chart changes to the selected normal type
    When OK is clicked
    And the document is saved and closed then re-opened
    Then the chart setting is not lost

# Source: AOOTest-741_Adjust_chart_Chart_type_Column_3D.html
Feature: Adjust chart Chart type Column 3D

Scenario: Adjust chart Chart type Column 3D
  Given Launch Applications and create a sc document and input data, such as this Item Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00
  When Select a range from the data then click Insert Chart
  And Click Finish button and a chart is created on the selected range
  And Double-click the chart to chart edit mode
  And Click Layout Chart Type
  Then Chart Type dialog pops up
  When Check Column in left panel
  Then Column type is displayed in right panel
  When Select one type in type list
  Then The chart changes to the selected 3D type
  When Change the 3D Look to Simple or Realistic
  Then The chart changes to the setting
  When Change the 3D Look Shape
  Then The chart changes to the setting
  When Click OK
  And Save and close document then re-open
  Then The chart setting is not lost

# Source: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html
Feature: Adjust XY Scatter Chart Type

Scenario: Change chart type to XY Scatter and configure smooth lines
Given I launch the application and create a spreadsheet document with data
And I input data with columns Item, Units, Counts, and Total
When I select a range from the data and click Insert Chart
And I click the Finish button to create a chart on the selected range
And I double-click the chart to enter chart edit mode
Then I click Layout and then Chart Type
And the Chart Type dialog pops up
When I check XY(Scatter) in the left panel
Then the XY(Scatter) type is displayed in the right panel
When I select one type in the type list
Then the chart changes to the selected XY(Scatter) type
When I check the option Smooth lines and click the Properties button
Then the Smooth Lines dialog pops up
When I check Cubic spline or B-Spline and adjust Resolution and Data points order and click OK
Then the smooth lines properties is saved
When I check or uncheck the option Sort by X values
Then the chart changes to the setting
When I click OK
And I save and close the document then re-open it
Then the chart setting is not lost

# Source: AOOTest-746_Adjust_chart_Chart_type_Pie.html
Feature: Adjust chart Chart type Pie

  Scenario: Change the chart type to Pie with 3D Look and verify persistence
    Given Applications are launched and a sc document is created with input data
    And a range is selected from the data
    When Insert Chart is clicked
    And the Finish button is clicked
    Then a chart is created on the selected range
    When the chart is double-clicked to enter chart edit mode
    And Layout Chart Type is clicked
    Then the Chart Type dialog pops up
    When Pie is checked in the left panel
    Then Pie type is displayed in the right panel
    When one type is selected in the type list
    Then the chart changes to the selected Pie type
    When the option 3D Look is checked
    Then the chart changes to the setting
    When OK is clicked
    And the document is saved and closed then re-opened
    Then the chart setting is not lost

# Source: AOOTest-745_Adjust_chart_Chart_type_Net.html
Feature: Adjust chart Chart type Net

  Scenario: Adjust chart type to Net and verify settings persist
    Given the application is launched and a spreadsheet document is created with data
    When a range from the data is selected and Insert Chart is clicked
    And the Finish button is clicked to create a chart on the selected range
    And the chart is double-clicked to enter chart edit mode
    And Layout Chart Type is clicked
    Then the Chart Type dialog pops up
    When Net is checked in the left panel
    Then Net type is displayed in the right panel
    When one type is selected in the type list
    Then the chart changes to the selected Net type
    When the Stack series option is checked and On top or Percent is chosen
    Then the chart changes to the setting
    When OK is clicked
    And the document is saved and closed then re-opened
    Then the chart setting is not lost

# Source: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html
Feature: Adjust chart Chart type Bar 3D Look

Scenario: Adjust chart Chart type Bar 3D Look
Given Application is launched and a sc document is created with data
And the data contains Item, Units, Counts, and Total with values Binders, $3.00, 38, $114.00; Desk, $5.00, 47, $235.00; PEN, $8.00, 34, $272.00; Pen Sets, $12.00, 15, $180.00; Pencils, $1.00, 55, $55.00
When a range is selected from the data and Insert Chart is clicked
And the Finish button is clicked
Then a chart is created on the selected range
When the chart is double-clicked to enter chart edit mode
And Layout Chart Type is clicked
Then the Chart Type dialog pops up
When Bar is checked in the left panel
Then Bar type is displayed in the right panel
When one type is selected in the type list
Then the chart changes to the selected 3D type
When the 3D Look is changed to Simple or Realistic
Then the chart changes to the setting
When the 3D Look Shape is changed
Then the chart changes to the setting
When OK is clicked
And the document is saved and closed then re-opened
Then the chart setting is not lost

# Source: AOOTest-737_Adjust_chart_Chart_type_Area.html
Feature: Adjust chart Chart type Area

Scenario: Change chart type to Area and apply 3D Look
Given Launch Application and create a sc document and input data,such as this Item  Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00
When Select a range from the data then click Insert-)Chart
And Click Finish button and a chart is created on the selected range
And Double-click the chart to chart edit mode
And Click Layout-)Chart Type
Then Chart Type dialog pops up
When Check 'Area' in left panel
Then Area type is displayed in right panel
When Select one type in type list in right panel:
Then The chart changes to the selected Area type
When Check the option '3D Look'
Then The chart changes to the setting
When Click OK
And Save and close document then re-open
Then The chart setting is not lost

# Source: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
Feature: Adjust chart Chart type Column and Line

Scenario: Adjust chart type to Column and Line
Given I launch Applications and create a sc document and input data
And I select a range from the data then click Insert Chart
And I click Finish button and a chart is created on the selected range
And I double-click the chart to enter chart edit mode
When I click Layout Chart Type
Then Chart Type dialog pops up
When I check Column and Line in left panel
Then Column and Line type is displayed in right panel
When I select one type in type list
Then The chart changes to the selected Column and Line type
When I change the Number of lines
Then The chart changes to the setting
When I click OK
And I save and close document then re-open
Then The chart setting is not lost

# Source: AOOTest-747_Adjust_chart_Chart_type_Stock.html
Feature: Adjust chart Chart type Stock

Scenario: Change chart type to Stock and verify persistence
  Given the application is launched and a spreadsheet document is created with data
  When the user inputs data for Items, Units, Counts, and Total
  And the user selects a range from the data
  And the user clicks Create Chart
  And the user clicks Finish to create the chart on the selected range
  And the user double-clicks the chart to enter chart edit mode
  And the user clicks Layout Chart Type
  Then the Chart Type dialog pops up
  When the user checks Stock in the left panel
  Then the Stock type is displayed in the right panel
  When the user selects a stock type from the type list
  Then the chart changes to the selected stock type
  When the user clicks OK
  And saves and closes the document
  And re-opens the document
  Then the chart setting is not lost

# Source: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html
Feature: Adjust chart Chart type Line Stack series

Scenario: Change chart type to Line with Stack series options
Given I launch the application and create a sc document
And I input data with Item, Units, Counts and Total columns
When I select a range from the data
And I click Insert - Chart
And I click the Finish button
Then a chart is created on the selected range
When I double-click the chart to enter chart edit mode
And I click Layout - Chart Type
Then the Chart Type dialog pops up
When I check 'Line' in the left panel
Then the Line type is displayed in the right panel
When I select one type in the type list
Then the chart changes to the selected Line type
When I check the option 'Stack series' and choose 'On top' or 'Percent'
Then the chart changes to the setting correctly
When I click OK
And I save and close the document then re-open
Then the chart setting is not lost

