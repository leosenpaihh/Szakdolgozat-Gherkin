# Csoport: 8
# Feltetel: hasonlo_utasitassal_r3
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
    Given I launch the application
    And I create a spreadsheet document
    And I input data with the following items:
      | Item        | Units | Counts | Total    |
      | Binders     | $3.00 | 38     | $114.00  |
      | Desk        | $5.00 | 47     | $235.00  |
      | PEN         | $8.00 | 34     | $272.00  |
      | Pen Sets    | $12.00| 15     | $180.00  |
      | Pencils     | $1.00 | 55     | $55.00   |

  Scenario Outline: Adjust chart type and ensure settings are preserved
    When I select a range from the data
    And I click "Insert" -> "Chart"
    And I click the "Finish" button
    And I double-click the chart to enter edit mode
    Then I click "Layout" -> "Chart Type"
    And I check "<ChartType>" in the left panel
    And I select one type in type list
    And I click "OK"
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost

    Examples:
      | ChartType                        |
      | Line                             |
      | Column                           |
      | Bar                              |
      | Column 3D                        |
      | XY(Scatter)                     |
      | Pie                              |
      | Net                              |
      | Bar 3D Look                     |
      | Area                             |
      | Column and Line                  |
      | Stock                            |
      | Line Stack series                |

  Scenario: Adjust chart type to 3D Look
    When I select a range from the data
    And I click "Insert" -> "Chart"
    And I click the "Finish" button
    And I double-click the chart to enter edit mode
    Then I click "Layout" -> "Chart Type"
    And I check "Column" in the left panel
    And I select one type in type list
    And I change the 3D Look to "Simple" or "Realistic"
    And I change the 3D Look Shape
    And I click "OK"
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost

  Scenario: Adjust chart type to Area with 3D Look
    When I select a range from the data
    And I click "Insert" -> "Chart"
    And I click the "Finish" button
    And I double-click the chart to enter edit mode
    Then I click "Layout" -> "Chart Type"
    And I check "Area" in the left panel
    And I select one type in type list
    And I check the option "3D Look"
    And I click "OK"
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost
