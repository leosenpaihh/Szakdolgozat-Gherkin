# Csoport: 8
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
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

Feature: Adjust chart chart type

  Background:
    Given Launch Applications and create a sc document and input data such as Item Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00
    And Select a range from the data then click Insert Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode

  Scenario: AOOTest-743 Adjust chart Chart type Line Smooth lines
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check 'Line' in left panel
    Then Line type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected Line type
    When Check the option 'Smooth lines' then click button Properties
    Then Smooth Lines dialog pops up
    When Check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK
    Then Smooth lines properties is saved
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: AOOTest-742 Adjust chart Chart type Column Normal
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check Column in left panel
    Then Column type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected normal type
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: AOOTest-739 Adjust chart Chart type Bar Normal
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check 'Bar' in left panel
    Then Bar type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected normal type
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: AOOTest-741 Adjust chart Chart type Column 3D
    When Click Layout Chart Type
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

  Scenario: AOOTest-748 Adjust chart Chart type XYScatter
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check 'XY(Scatter)' in left panel
    Then XY(Scatter) type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected XY(Scatter) type
    When Check the option 'Smooth lines' then click button Properties
    Then Smooth Lines dialog pops up
    When Check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK
    Then Smooth lines properties is saved
    When Check or Uncheck the option 'Sort by X values'
    Then Chart changes to the setting
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: AOOTest-746 Adjust chart Chart type Pie
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check 'Pie' in left panel
    Then Pie type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected Pie type
    When Check the option '3D Look'
    Then The chart changes to the setting
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: AOOTest-745 Adjust chart Chart type Net
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check 'Net' in left panel
    Then Net type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected Net type
    When Check the option 'Stack series' then choose 'On top' or 'Percent'
    Then The chart changes to the setting
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: AOOTest-738 Adjust chart Chart type Bar 3D Look
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check 'Bar' in left panel
    Then Bar type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected 3D type
    When Change the 3D Look to Simple or Realistic
    Then The chart changes to the setting
    When Change the 3D Look Shape
    Then The chart changes to the setting
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: AOOTest-737 Adjust chart Chart type Area
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check 'Area' in left panel
    Then Area type is displayed in right panel
    When Select one type in type list in right panel
    Then The chart changes to the selected Area type
    When Check the option '3D Look'
    Then The chart changes to the setting
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: AOOTest-740 Adjust chart Chart type Column and Line
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check Column and Line in left panel
    Then Column and Line type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected Column and Line type
    When Change the Number of lines
    Then The chart changes to the setting
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: AOOTest-747 Adjust chart Chart type Stock
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check 'Stock' in left panel
    Then Stock type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected stock type
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Scenario: AOOTest-744 Adjust chart Chart type Line Stack series
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check 'Line' in left panel
    Then Line type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected Line type
    When Check the option 'Stack series' then choose 'On top' or 'Percent'
    Then The chart changes to the setting correctly
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost
