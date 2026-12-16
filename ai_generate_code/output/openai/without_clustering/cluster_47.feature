# Cluster: 47
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-302_Create_Bire_Chart_in_SC.html
Feature: Create Bar Chart in Spreadsheet Application

  Background:
    Given Launch application and create a SC document
    And Input some data in several columns and rows

  Scenario: Creating a Normal Column Chart
    When Select these data and from menu 'Insert->Chart' and then click 'Finish' button
    Then A default Normal Column chart is created

  Scenario: Editing the Chart
    Given the chart is in edit mode
    When Double click chart
    Then Chart type is changed

  Scenario Outline: Changing Chart Type to 3D
    When Change Chart Type from '<initial_type>' to '<new_type>'
    Then Chart type is changed
    And In Chart Type dialog, check '3D Look' and choose 'Simple' select '<shape>' for 'Shape' option
    Then '<expected_result>'

    Examples:
      | initial_type        | new_type           | shape      | expected_result  |
      | Column Stacked      | Percent Stacked    | Box       | Simple Box:      |
      | Column Stacked      | Percent Stacked    | Cylinder   | Simple Cylinder:  |
      | Column Stacked      | Percent Stacked    | Cone       | Simple Cone:      |
      | Column Stacked      | Percent Stacked    | Pyramid    | Simple Pyramid:   |

# Source: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
Feature: Create Column Chart in SC

  Background:
    Given the application is launched
    And a SC document is created

  Scenario: Create a Normal Column Chart
    When inputting some data in several columns and rows
    And selecting the data and choosing 'Insert - Chart' from the menu
    And clicking the 'Finish' button
    Then a default Normal Column chart is created

  Scenario: Change Chart Type
    Given the chart is in edit mode
    When changing the Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed

  Scenario Outline: Change to 3D Chart with different Shapes
    When checking '3D Look' and choosing '<Shape>' for 'Shape' option
    Then the result should be '<Expected Result>'

    Examples:
      | Shape    | Expected Result  |
      | Simple   | Simple Box       |
      | Cylinder | Simple Cylinder   |
      | Cone     | Simple Cone      |
      | Pyramid  | Simple Pyramid   |

# Source: AOOTest-303_Create_Column_Chart_in_SC.html
Feature: Create Column Chart in SC

  Background: 
    Given the application is launched
    And a new SC document is created

  Scenario: Create and modify a column chart
    When I input some data in several columns and rows
    And I select this data and from menu 'Insert->Chart' and then click 'Finish' button
    Then a default Normal Column chart is created

    When I double click the chart
    Then the chart type is in edit mode

    When I change the Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed

    When I check '3D Look' and choose 'Simple' for 'Shape' option
    Then the chart type is 'Simple Box'

    When I repeat the last step, selecting 'Cylinder' and click 'OK'
    Then the chart type is 'Simple Cylinder'

    When I repeat the last step, selecting 'Cone' and click 'OK'
    Then the chart type is 'Simple Cone'

    When I repeat the last step, selecting 'Pyramid' and click 'OK'
    Then the chart type is 'Simple Pyramid'

