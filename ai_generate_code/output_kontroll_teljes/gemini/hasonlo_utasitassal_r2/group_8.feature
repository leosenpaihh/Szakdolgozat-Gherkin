# Csoport: 8
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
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

Feature: Adjust Chart Types in Spreadsheet

Background:
  Given a spreadsheet document with sample data
  And a chart is created from the selected data range
  And the chart is in edit mode

Scenario Outline: Adjusting various chart types
  When I click Layout-Chart Type
  Then the Chart Type dialog pops up
  And I check <chart_type> in the left panel
  And <chart_type> type is displayed in the right panel
  And I select one type from the type list
  Then the chart changes to the selected <chart_type> type
  And I perform additional settings <additional_settings>
  And I click OK
  And I save and close the document
  And I re-open the document
  Then the chart setting is not lost

  Examples:
    | chart_type | additional_settings |
    | Line | 'Smooth lines' checked, 'Cubic spline' or 'B-Spline' selected, Resolution/Data points adjusted |
    | Column | No additional settings |
    | Bar | No additional settings |
    | Column | 3D Look set to Simple or Realistic, 3D Look Shape changed |
    | XY(Scatter) | 'Smooth lines' with 'Cubic spline'/'B-Spline' selected, 'Sort by X values' toggled |
    | Pie | '3D Look' checked |
    | Net | 'Stack series' set to 'On top' or 'Percent' |
    | Bar | 3D Look set to Simple or Realistic, 3D Look Shape changed |
    | Area | '3D Look' checked |
    | Column and Line | Number of lines changed |
    | Stock | No additional settings |
    | Line | 'Stack series' set to 'On top' or 'Percent' |
