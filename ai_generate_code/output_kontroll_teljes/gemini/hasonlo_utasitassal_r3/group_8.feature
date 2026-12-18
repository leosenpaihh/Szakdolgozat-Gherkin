# Csoport: 8
# Feltetel: hasonlo_utasitassal_r3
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

Feature: Adjust Chart Types

Background:
Given I have launched the application and created a spreadsheet document
And I have entered the following data:
| Item | Units | Counts | Total |
| Binders | $3.00 | 38 | $114.00 |
| Desk | $5.00 | 47 | $235.00 |
| PEN | $8.00 | 34 | $272.00 |
| Pen Sets | $12.00 | 15 | $180.00 |
| Pencils | $1.00 | 55 | $55.00 |
And I select the data range and click Insert Chart
And I click the Finish button to create a chart
And I double-click the chart to enter chart edit mode

Scenario Outline: Adjusting various chart types and settings
When I click Layout then Chart Type
Then the Chart Type dialog should pop up
And I check "<ChartType>" in the left panel
Then the "<ChartType>" type should be displayed in the right panel
And I select a type from the list
And the chart should change to the selected type
And I apply the additional setting "<AdditionalSetting>"
And I click OK
And I save and close the document
And I re-open the document
Then the chart setting should not be lost

Examples:
| ChartType | AdditionalSetting |
| Line | Smooth lines with Cubic spline |
| Column | Normal |
| Bar | Normal |
| Column | 3D Look Simple or Realistic |
| XY(Scatter) | Smooth lines with Cubic spline and Sort by X values |
| Pie | 3D Look |
| Net | Stack series On top or Percent |
| Bar | 3D Look Simple or Realistic |
| Area | 3D Look |
| Column and Line | Number of lines adjustment |
| Stock | None |
| Line | Stack series On top or Percent |
