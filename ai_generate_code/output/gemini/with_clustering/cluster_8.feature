# Cluster: 8
# AI: GEMINI
# Tesztesetek száma: 12

Feature: Adjust Chart Types in Spreadsheet

  Background:
    Given I launch the spreadsheet application and create a document
    And I input the following data:
      | Item      | Units | Counts | Total   |
      | Binders   | $3.00 | 38     | $114.00 |
      | Desk      | $5.00 | 47     | $235.00 |
      | PEN       | $8.00 | 34     | $272.00 |
      | Pen Sets  | $12.00| 15     | $180.00 |
      | Pencils   | $1.00 | 55     | $55.00  |
    And I select the data range and click Insert Chart
    And I click Finish to create the chart
    And I double-click the chart to enter edit mode
    And I click Layout then Chart Type

  Scenario Outline: Adjusting chart types with various settings
    When I check <ChartType> in the left panel
    And I select a type from the list
    And I perform the additional <Configuration>
    And I click OK
    And I save and close the document
    Then when I re-open the document the chart settings should be preserved

    Examples:
      | ChartType      | Configuration                                                                                              |
      | Line           | set Smooth lines to Cubic spline with resolution and data points                                           |
      | Column         | normal setting                                                                                             |
      | Bar            | normal setting                                                                                             |
      | Column         | set 3D Look to Simple or Realistic and choose 3D shape                                                     |
      | XY(Scatter)    | set Smooth lines and toggle Sort by X values                                                               |
      | Pie            | toggle 3D Look                                                                                             |
      | Net            | set Stack series to On top or Percent                                                                      |
      | Bar            | set 3D Look to Simple or Realistic and choose 3D shape                                                     |
      | Area           | toggle 3D Look                                                                                             |
      | Column and Line| change Number of lines                                                                                     |
      | Stock          | normal setting                                                                                             |
      | Line           | set Stack series to On top or Percent                                                                      |