# Csoport: 8
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
# Teszt: AOOTest-742_Adjust_chart_Chart_type_Column_Normal.html
# Teszt: AOOTest-739_Adjust_chart_Chart_type_Bar_Normal.html
# Teszt: AOOTest-741_Adjust_chart_Chart_type_Column_3D.html
# Teszt: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html
# Teszt: AOOTest-746_Adjust_chart_Chart_type_Pie.html
# Teszt: AOOTest-745_Adjust_chart_Chart_type_Net.html
# Teszt: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html
# Teszt: AOOTest-737_Adjust_chart_Chart_type_Area.html
# Teszt: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
# Teszt: AOOTest-747_Adjust_chart_Chart_type_Stock.html
# Teszt: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html

Feature: Adjust Chart Types in Application

  Background:
    Given Launch Application and create a sc document and input data, such as:
      | Item      | Units | Counts | Total   |
      | Binders   | $3.00 | 38     | $114.00 |
      | Desk      | $5.00 | 47     | $235.00 |
      | PEN       | $8.00 | 34     | $272.00 |
      | Pen Sets  | $12.00| 15     | $180.00 |
      | Pencils   | $1.00 | 55     | $55.00  |

  Scenario: Adjust chart to Line type with Smooth Lines
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check 'Line' in left panel
    And Select one type in type list
    And Check the option 'Smooth lines' then click button Properties
    And Check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart to Column type Normal
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check Column in left panel
    And Select one type in type list
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart to Bar type Normal
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check 'Bar' in left panel
    And Select one type in type list
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart to Column type 3D
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check Column in left panel
    And Select one type in type list
    And Change the 3D Look to Simple or Realistic
    And Change the 3D Look Shape
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart to XY Scatter type
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check 'XY(Scatter)' in left panel
    And Select one type in type list
    And Check the option 'Smooth lines' then click button Properties
    And Check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK
    And Check or Uncheck the option 'Sort by X values'
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart to Pie type
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check 'Pie' in left panel
    And Select one type in type list
    And Check the option '3D Look'
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart to Net type
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check 'Net' in left panel
    And Select one type in type list
    And Check the option 'Stack series' then choose 'On top' or 'Percent'
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart to Bar type 3D Look
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check 'Bar' in left panel
    And Select one type in type list
    And Change the 3D Look to Simple or Realistic
    And Change the 3D Look Shape
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart to Area type
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check 'Area' in left panel
    And Select one type in type list in right panel
    And Check the option '3D Look'
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart to Column and Line type
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check Column and Line in left panel
    And Select one type in type list
    And Change the Number of lines
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart to Stock type
    When Select a range from the data then click Create-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check 'Stock' in left panel
    And Select one type in type list
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart to Line type with Stack series
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check 'Line' in left panel
    And Select one type in type list
    And Check the option 'Stack series' then choose 'On top' or 'Percent'
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost
