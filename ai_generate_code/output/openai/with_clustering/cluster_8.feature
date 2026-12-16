# Cluster: 8
# AI: OPENAI
# Tesztesetek száma: 12

Feature: Adjust Chart Type in Document

  Background: 
    Given the application is launched and a sc document is created with the following data:
      | Item      | Units | Counts | Total   |
      | Binders   | $3.00 | 38     | $114.00 |
      | Desk      | $5.00 | 47     | $235.00 |
      | PEN       | $8.00 | 34     | $272.00 |
      | Pen Sets  | $12.00| 15     | $180.00 |
      | Pencils   | $1.00 | 55     | $55.00  |

  Scenario Outline: Adjust chart type and preserve settings
    When I select a range from the data then click Insert -> Chart
    And I click the Finish button
    And I double-click the chart to enter chart edit mode
    Then I click Layout -> Chart Type
    And I check "<ChartType>" in the left panel
    And I select one type in type list
    And I check the option "<Option>" if applicable
    And I click OK
    And I save and close the document then re-open
    Then the chart setting is not lost

    Examples: 
      | ChartType            | Option                                |
      | Line                 | Smooth lines                          |
      | Column               |                                      |
      | Bar                  |                                      |
      | Column               | 3D Look: Simple or Realistic         |
      | XY(Scatter)         | Smooth lines                          |
      | Pie                  | 3D Look                               |
      | Net                  | Stack series: On top or Percent      |
      | Bar                  | 3D Look: Simple or Realistic         |
      | Area                 | 3D Look                               |
      | Column and Line      | Number of lines                       |
      | Stock                |                                      |
      | Line                 | Stack series: On top or Percent      |