# Csoport: 8
# Feltetel: hasonlo_utasitassal_r2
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
    Given Applications is launched and a sc document is created with data:
      | Item     | Units | Counts | Total  |
      | Binders  | $3.00 | 38     | $114.00 |
      | Desk     | $5.00 | 47     | $235.00 |
      | PEN      | $8.00 | 34     | $272.00 |
      | Pen Sets | $12.00 | 15    | $180.00 |
      | Pencils  | $1.00 | 55     | $55.00  |
    And a range from the data is selected
    And Insert Chart is clicked
    And Finish is clicked and a chart is created on the selected range
    And the chart is double-clicked to enter chart edit mode

  Scenario Outline: Adjust chart type and verify setting persistence
    When Layout Chart Type is clicked
    Then Chart Type dialog pops up
    And "<chartType>" is checked in left panel
    And "<chartType>" type is displayed in right panel
    When one type is selected in type list
    Then the chart changes to the selected "<chartType>" type
    And <optionAction>
    When OK is clicked
    And the document is saved, closed, and re-opened
    Then the chart setting is not lost

    Examples:
      | chartType     | optionAction                                                                                   |
      | Line          | "Smooth lines" is checked and Properties is clicked, then "Cubic spline" or "B-Spline" is checked, Resolution and Data points order are adjusted, and OK is clicked; the smooth lines properties is saved |
      | Column        | no additional option is changed                                                                |
      | Bar           | no additional option is changed                                                                |
      | Column        | one type in type list is selected as 3D type, the 3D Look is changed to Simple or Realistic, and the 3D Look Shape is changed |
      | XY(Scatter)   | "Smooth lines" is checked and Properties is clicked, then "Cubic spline" or "B-Spline" is checked, Resolution and Data points order are adjusted, and OK is clicked; "Sort by X values" is checked or unchecked |
      | Pie           | "3D Look" option is checked                                                                    |
      | Net           | "Stack series" option is checked and "On top" or "Percent" is chosen                           |
      | Bar           | one type in type list is selected as 3D type, the 3D Look is changed to Simple or Realistic, and the 3D Look Shape is changed |
      | Area          | "3D Look" option is checked                                                                    |
      | Column and Line | the Number of lines is changed                                                               |
      | Stock         | no additional option is changed                                                                |
      | Line          | "Stack series" option is checked and "On top" or "Percent" is chosen                           |
