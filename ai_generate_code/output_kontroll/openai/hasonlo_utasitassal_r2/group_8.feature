# Csoport: 8
# Feltetel: hasonlo_utasitassal_r2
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
    Given Launch Application and create a sc document and input data such as:
      | Item        | Units | Counts | Total   |
      | Binders     | $3.00 | 38     | $114.00 |
      | Desk        | $5.00 | 47     | $235.00 |
      | PEN         | $8.00 | 34     | $272.00 |
      | Pen Sets    | $12.00| 15     | $180.00 |
      | Pencils     | $1.00 | 55     | $55.00  |

  Scenario Outline: Adjust chart to type <ChartType>
    When Select a range from the data then click Insert-)Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    Then Click Layout-)Chart Type
    And Check '<ChartType>' in left panel
    And Select one type in type list
    And Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

  Examples:
    | ChartType                     |
    | Line                         |
    | Column                       |
    | Bar                          |
    | Column 3D                    |
    | XY(Scatter)                  |
    | Pie                          |
    | Net                          |
    | Bar 3D Look                 |
    | Area                         |
    | Column and Line              |
    | Stock                        |
    | Line Stack series            |
