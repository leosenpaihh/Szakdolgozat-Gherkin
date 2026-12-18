# Csoport: 8
# Feltetel: hasonlo_utasitassal_r3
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

Feature: Adjust chart type settings in spreadsheet documents

Background:
Given a spreadsheet document is created with the following data
| Item     | Units | Counts | Total   |
| Binders  | $3.00 | 38     | $114.00 |
| Desk     | $5.00 | 47     | $235.00 |
| PEN      | $8.00 | 34     | $272.00 |
| Pen Sets | $12.00| 15     | $180.00 |
| Pencils  | $1.00 | 55     | $55.00  |
And a range from the data is selected and a chart is created
And the chart is opened in chart edit mode

Scenario Outline: Adjust chart type to <ChartType> and verify settings persist
Given the chart edit mode is active
When Layout Chart Type is clicked
Then the Chart Type dialog pops up
And <ChartType> is checked in the left panel
And the <ChartType> type is displayed in the right panel
When one type is selected in the type list
Then the chart changes to the selected <ChartType> type
And <AdditionalSetting> is applied
When OK is clicked
And the document is saved, closed, and re-opened
Then the chart setting is not lost

Examples:
| ChartType       | AdditionalSetting                                                                 |
| Line            | Smooth lines option is checked with properties dialog and Cubic spline or B-Spline with adjusted Resolution and Data points order |
| Column          | normal type is selected                                                          |
| Bar             | normal type is selected                                                          |
| Column          | 3D type is selected and 3D Look changed to Simple or Realistic with Shape adjusted |
| XY(Scatter)     | Smooth lines option is checked with properties dialog and Sort by X values toggled |
| Pie             | 3D Look option is checked                                                        |
| Net             | Stack series option is checked and On top or Percent chosen                      |
| Bar             | 3D type is selected and 3D Look changed to Simple or Realistic with Shape adjusted |
| Area            | 3D Look option is checked                                                        |
| Column and Line | Number of lines is changed                                                       |
| Stock           | stock type is selected                                                           |
| Line            | Stack series option is checked and On top or Percent chosen                      |
