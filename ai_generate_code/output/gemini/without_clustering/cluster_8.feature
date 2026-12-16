# Cluster: 8
# AI: GEMINI
# Tesztesetek száma: 12

# Source: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
Feature: Adjust chart chart type to Line with Smooth lines

Background:
Given I have launched the application
And I have created a spreadsheet document with the following data:
| Item | Units | Counts | Total |
| Binders | 3.00 | 38 | 114.00 |
| Desk | 5.00 | 47 | 235.00 |
| PEN | 8.00 | 34 | 272.00 |
| Pen Sets | 12.00 | 15 | 180.00 |
| Pencils | 1.00 | 55 | 55.00 |
And I select the data range
And I insert a chart and click Finish
And I double-click the chart to enter edit mode

Scenario: Adjust Line chart to Smooth lines
When I click Layout then Chart Type
Then the Chart Type dialog pops up
When I check Line in the left panel
Then the Line type is displayed in the right panel
When I select a line type
Then the chart changes to the selected Line type
When I check the option Smooth lines and click Properties
Then the Smooth Lines dialog pops up
When I check Cubic spline or B-Spline and adjust Resolution and Data points order
And I click OK
Then the Smooth lines properties are saved
When I click OK
And I save and close the document
And I re-open the document
Then the chart setting is not lost

# Source: AOOTest-742_Adjust_chart_Chart_type_Column_Normal.html
Feature: Adjust chart type to Column Normal

Background:
Given I have launched the application and created a spreadsheet document
And I have entered the following data:
| Item | Units | Counts | Total |
| Binders | 3.00 | 38 | 114.00 |
| Desk | 5.00 | 47 | 235.00 |
| PEN | 8.00 | 34 | 272.00 |
| Pen Sets | 12.00 | 15 | 180.00 |
| Pencils | 1.00 | 55 | 55.00 |
And I select the data range
And I click Insert then Chart
And I click the Finish button to create a chart

Scenario: Adjust chart type to Column Normal
When I double-click the chart to enter edit mode
And I click Layout then Chart Type
Then the Chart Type dialog pops up
When I check Column in the left panel
Then Column type is displayed in the right panel
When I select a Column type from the list
Then the chart changes to the selected normal type
When I click OK
And I save and close the document
And I re-open the document
Then the chart setting is preserved

# Source: AOOTest-739_Adjust_chart_Chart_type_Bar_Normal.html
Feature: Adjust chart type to Bar Normal

  Background:
    Given the application is launched
    And a spreadsheet document is created
    And the following data is input:
      | Item     | Units | Counts | Total   |
      | Binders  | $3.00 | 38     | $114.00 |
      | Desk     | $5.00 | 47     | $235.00 |
      | PEN      | $8.00 | 34     | $272.00 |
      | Pen Sets | $12.00| 15     | $180.00 |
      | Pencils  | $1.00 | 55     | $55.00  |
    And a range of the data is selected
    And a chart is created by clicking Insert then Chart and Finish
    And the chart is double-clicked to enter chart edit mode

  Scenario Outline: Adjust chart type to Bar Normal
    When I click Layout then Chart Type
    Then the Chart Type dialog pops up
    When I select Bar in the left panel
    Then Bar type is displayed in the right panel
    When I select the type "<type>"
    Then the chart changes to the selected normal type
    And I click OK
    And I save and close the document then re-open it
    Then the chart setting is not lost

    Examples:
      | type     |
      | Normal   |

# Source: AOOTest-741_Adjust_chart_Chart_type_Column_3D.html
Feature: Adjust chart to Column 3D type

Background:
Given a spreadsheet application is launched
And a new document is created with the following data:
| Item | Units | Counts | Total |
| Binders | $3.00 | 38 | $114.00 |
| Desk | $5.00 | 47 | $235.00 |
| PEN | $8.00 | 34 | $272.00 |
| Pen Sets | $12.00 | 15 | $180.00 |
| Pencils | $1.00 | 55 | $55.00 |
And a chart is created from the selected data range

Scenario Outline: Adjust chart to Column 3D type
Given the chart is in edit mode
When I select Layout and click Chart Type
Then the Chart Type dialog should pop up
When I check Column in the left panel
Then the Column type is displayed in the right panel
When I select the "<Type>" in the type list
Then the chart changes to the selected 3D type
When I change the 3D Look to "<Look>"
Then the chart changes to the setting
When I change the 3D Look Shape to "<Shape>"
Then the chart changes to the setting
And I click OK
And I save and close the document
And I re-open the document
Then the chart setting should be preserved

Examples:
| Type | Look | Shape |
| 3D | Simple | Cylinder |
| 3D | Realistic | Cone |

# Source: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html
Feature: Adjust chart chart type XY Scatter

Background:
Given the application is launched
And a spreadsheet document is created
And the following data is entered:
| Item | Units | Counts | Total |
| Binders | $3.00 | 38 | $114.00 |
| Desk | $5.00 | 47 | $235.00 |
| PEN | $8.00 | 34 | $272.00 |
| Pen Sets | $12.00 | 15 | $180.00 |
| Pencils | $1.00 | 55 | $55.00 |
And a range of data is selected
And the user clicks Insert then Chart
And the user clicks Finish to create a chart
And the user double-clicks the chart to enter edit mode

Scenario: Adjust chart type to XY Scatter
When the user clicks Layout then Chart Type
Then the Chart Type dialog should pop up
When the user selects XY(Scatter) in the left panel
Then the XY(Scatter) types should be displayed in the right panel
When the user selects a specific type from the list
Then the chart should change to the selected XY(Scatter) type
When the user checks the option Smooth lines
And the user clicks the Properties button
Then the Smooth Lines dialog should pop up
When the user checks Cubic spline or B-Spline
And the user adjusts Resolution and Data points order
And the user clicks OK
Then the smooth lines properties should be saved
When the user toggles the Sort by X values option
Then the chart should change to the new setting
When the user clicks OK
And the user saves and closes the document
And the user re-opens the document
Then the chart settings should not be lost

# Source: AOOTest-746_Adjust_chart_Chart_type_Pie.html
Feature: Adjust chart type to Pie

  Background:
    Given I launch the application
    And I create a spreadsheet document with the following data:
      | Item      | Units | Counts | Total   |
      | Binders   | $3.00 | 38     | $114.00 |
      | Desk      | $5.00 | 47     | $235.00 |
      | PEN       | $8.00 | 34     | $272.00 |
      | Pen Sets  | $12.00| 15     | $180.00 |
      | Pencils   | $1.00 | 55     | $55.00  |
    And I select the data range
    And I click Insert then Chart
    And I click Finish to create the chart
    And I double-click the chart to enter edit mode

  Scenario Outline: Adjust chart type to Pie
    When I click Layout then Chart Type
    Then the Chart Type dialog pops up
    And I check Pie in the left panel
    And the Pie type is displayed in the right panel
    And I select <type> in the type list
    Then the chart changes to the selected Pie type
    And I check the option 3D Look
    Then the chart changes to the 3D look setting
    And I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is preserved

    Examples:
      | type      |
      | Pie       |

# Source: AOOTest-745_Adjust_chart_Chart_type_Net.html
Feature: Adjust chart type to Net

  Background:
    Given the user has launched the application
    And the user has created a spreadsheet document with the following data:
      | Item       | Units | Counts | Total   |
      | Binders    | $3.00 | 38     | $114.00 |
      | Desk       | $5.00 | 47     | $235.00 |
      | PEN        | $8.00 | 34     | $272.00 |
      | Pen Sets   | $12.00| 15     | $180.00 |
      | Pencils    | $1.00 | 55     | $55.00  |
    And the user selects the data range and inserts a chart
    And the user double-clicks the chart to enter edit mode

  Scenario Outline: Adjust chart type to Net
    When the user navigates to Layout and selects Chart Type
    Then the Chart Type dialog should pop up
    When the user checks Net in the left panel
    Then the Net type should be displayed in the right panel
    When the user selects one type from the list
    Then the chart should change to the selected Net type
    When the user checks the Stack series option and chooses <setting>
    Then the chart should change to the <setting> setting
    When the user clicks OK
    And the user saves and closes the document
    And the user re-opens the document
    Then the chart setting should be preserved

    Examples:
      | setting  |
      | On top   |
      | Percent  |

# Source: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html
Feature: Adjust chart type and 3D look

  Background:
    Given I have launched the application
    And I have created a spreadsheet document with the following data:
      | Item     | Units | Counts | Total   |
      | Binders  | $3.00 | 38     | $114.00 |
      | Desk     | $5.00 | 47     | $235.00 |
      | PEN      | $8.00 | 34     | $272.00 |
      | Pen Sets | $12.00| 15     | $180.00 |
      | Pencils  | $1.00 | 55     | $55.00  |
    And I select the data range
    And I insert a chart
    And I finish the chart creation
    And I enter chart edit mode by double-clicking the chart

  Scenario Outline: Adjust chart bar type and 3D settings
    When I click Layout then Chart Type
    Then the Chart Type dialog should pop up
    And I check Bar in the left panel
    And the Bar type is displayed in the right panel
    And I select <Type> from the type list
    Then the chart changes to the selected 3D type
    And I change the 3D Look to <Look>
    Then the chart changes to the setting
    And I change the 3D Look Shape to <Shape>
    Then the chart changes to the setting
    And I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost

    Examples:
      | Type     | Look     | Shape    |
      | Bar 3D   | Simple   | Cylinder |
      | Bar 3D   | Realistic| Pyramid  |

# Source: AOOTest-737_Adjust_chart_Chart_type_Area.html
Feature: Adjust chart type to Area

Background:
Given the application is launched
And a spreadsheet document is created with the following data:
| Item | Units | Counts | Total |
| Binders | $3.00 | 38 | $114.00 |
| Desk | $5.00 | 47 | $235.00 |
| PEN | $8.00 | 34 | $272.00 |
| Pen Sets | $12.00 | 15 | $180.00 |
| Pencils | $1.00 | 55 | $55.00 |
And a range is selected from the data
And a chart is created by clicking Insert then Chart and Finish

Scenario: Change chart type to Area with 3D Look
Given the chart is in edit mode
When I click Layout then Chart Type
Then the Chart Type dialog pops up
When I check 'Area' in the left panel
Then 'Area' type is displayed in the right panel
When I select one type in the type list in the right panel
Then the chart changes to the selected Area type
When I check the option '3D Look'
Then the chart changes to the setting
When I click OK
And I save and close the document
And I re-open the document
Then the chart setting is not lost

# Source: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
Feature: Adjust chart type to Column and Line

Background:
    Given I launch the application and create a spreadsheet document
    And I input the following data:
        | Item      | Units | Counts | Total   |
        | Binders   | $3.00 | 38     | $114.00 |
        | Desk      | $5.00 | 47     | $235.00 |
        | PEN       | $8.00 | 34     | $272.00 |
        | Pen Sets  | $12.00| 15     | $180.00 |
        | Pencils   | $1.00 | 55     | $55.00  |
    And I select the data range
    And I insert a chart and click Finish
    And I double-click the chart to enter chart edit mode

Scenario Outline: Adjust Column and Line chart settings
    When I click Layout and select Chart Type
    Then the Chart Type dialog pops up
    And I check Column and Line in the left panel
    And the Column and Line types are displayed in the right panel
    And I select <type> in the type list
    Then the chart changes to the selected <type>
    And I change the Number of lines
    Then the chart changes to the new setting
    And I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is preserved

    Examples:
        | type                  |
        | Column and Line type1 |

# Source: AOOTest-747_Adjust_chart_Chart_type_Stock.html
Feature: Adjust chart type to Stock

  Background:
    Given I launch the application
    And I create a spreadsheet document
    And I input the following data:
      | Item     | Units | Counts | Total   |
      | Binders  | $3.00 | 38     | $114.00 |
      | Desk     | $5.00 | 47     | $235.00 |
      | PEN      | $8.00 | 34     | $272.00 |
      | Pen Sets | $12.00| 15     | $180.00 |
      | Pencils  | $1.00 | 55     | $55.00  |
    And I select the data range
    And I click Create then Chart
    And I click Finish to create a chart
    And I double-click the chart to enter edit mode

  Scenario Outline: Adjust chart type to Stock
    When I click Layout then Chart Type
    Then the Chart Type dialog pops up
    When I check Stock in the left panel
    Then the Stock type is displayed in the right panel
    When I select <chart_type> in the type list
    Then the chart changes to the <chart_type>
    And I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost

    Examples:
      | chart_type        |
      | High-Low-Close    |
      | Open-High-Low-Close|
      | Volume-High-Low-Close|
      | Volume-Open-High-Low-Close|

# Source: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html
Feature: Adjust chart type to Line and Stack series

  Background:
    Given I have launched the application and created a spreadsheet document
    And I have input the following data:
      | Item       | Units | Counts | Total   |
      | Binders    | $3.00 | 38     | $114.00 |
      | Desk       | $5.00 | 47     | $235.00 |
      | PEN        | $8.00 | 34     | $272.00 |
      | Pen Sets   | $12.00| 15     | $180.00 |
      | Pencils    | $1.00 | 55     | $55.00  |
    And I select the range of data
    And I click Insert then Chart
    And I click Finish to create the chart
    And I double-click the chart to enter chart edit mode

  Scenario Outline: Adjust chart type and stack series settings
    When I click Layout then Chart Type
    Then the Chart Type dialog should pop up
    When I check Line in the left panel
    Then Line type is displayed in the right panel
    When I select <Type> from the type list
    Then the chart changes to the selected Line type
    When I check Stack series and choose <StackOption>
    Then the chart changes to the setting correctly
    And I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost

    Examples:
      | Type | StackOption |
      | Line | On top      |
      | Line | Percent     |

