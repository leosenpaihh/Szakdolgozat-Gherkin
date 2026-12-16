# Cluster: 47
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-302_Create_Bire_Chart_in_SC.html
Feature: Create Bire Chart in SC

  Background:
    Given I launch the application and create an SC document
    And I input data into several columns and rows

  Scenario: Create a default chart
    When I select the data
    And I navigate to menu Insert then Chart
    And I click the Finish button
    Then a default Normal Column chart is created

  Scenario Outline: Change chart type and 3D properties
    Given the chart is in edit mode
    When I change the Chart Type to <ChartType>
    And I check 3D Look
    And I select <Shape> as the shape option
    And I click OK
    Then the chart type is updated to <ExpectedShape>

    Examples:
      | ChartType      | Shape    | ExpectedShape   |
      | Column Stacked | Box      | Simple Box      |
      | Column Stacked | Cylinder | Simple Cylinder |
      | Column Stacked | Cone     | Simple Cone     |
      | Column Stacked | Pyramid  | Simple Pyramid  |

  Scenario: Change chart type to Percent Stacked
    Given the chart is in edit mode
    When I change the Chart Type from Column Stacked to Percent Stacked
    Then the chart type is changed

# Source: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
Feature: Create and modify column charts in Spreadsheet

  Background:
    Given I launch the application and create a spreadsheet document
    And I input data in several columns and rows
    And I select the data and insert a default chart

  Scenario: Create and modify column chart types
    When I select 'Insert' then 'Chart' and click 'Finish'
    Then a default Normal Column chart is created
    When I double click the chart to enter edit mode
    And I change the Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed to 'Percent Stacked'

  Scenario Outline: Configure 3D chart shapes
    When I double click the chart to enter edit mode
    And I check '3D Look' in the Chart Type dialog
    And I select 'Simple' and set 'Shape' to '<shape>'
    And I click 'OK'
    Then the chart shape is updated to '<shape>'

    Examples:
      | shape    |
      | Box      |
      | Cylinder |
      | Cone     |
      | Pyramid  |

# Source: AOOTest-303_Create_Column_Chart_in_SC.html
Feature: Create and Modify Column Chart in Spreadsheet

Background:
  Given the application is launched
  And a new Spreadsheet document is created
  And data is inputted into several columns and rows

Scenario: Create a default column chart
  When the user selects the data
  And navigates to Insert then Chart
  And clicks the Finish button
  Then a default Normal Column chart is created

Scenario: Modify chart type and 3D appearance
  Given a chart is created
  When the user double clicks the chart to enter edit mode
  And changes the chart type from Column Stacked to Percent Stacked
  Then the chart type is updated

Scenario Outline: Configure 3D chart shapes
  Given a chart is in edit mode
  When the user opens the Chart Type dialog
  And checks 3D Look
  And selects Simple for the type
  And selects <Shape> for the Shape option
  And clicks OK
  Then the chart displays as Simple <Shape>

  Examples:
  | Shape    |
  | Box      |
  | Cylinder |
  | Cone     |
  | Pyramid  |

