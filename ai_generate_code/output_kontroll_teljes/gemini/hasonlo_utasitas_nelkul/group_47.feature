# Csoport: 47
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html

Feature: Create Charts in SC Document

  Background:
    Given I launch the application
    And I create a new SC document
    And I input data into several columns and rows
    And I select the data
    When I select Insert from the menu and click Chart
    And I click the Finish button
    Then a default Normal Column chart is created

  Scenario Outline: Verify Chart Type and 3D Shape modification
    Given I double click the chart to enter edit mode
    When I change the Chart Type from Column Stacked to Percent Stacked
    And I check 3D Look in the Chart Type dialog
    And I select Simple as the type
    And I select <Shape> as the shape
    And I click OK
    Then the chart type is changed to Simple <Shape>

    Examples:
      | Shape    |
      | Box      |
      | Cylinder |
      | Cone     |
      | Pyramid  |

  Scenario: AOOTest-302 Create Bire Chart in SC
    Given I double click the chart to enter edit mode
    When I change the Chart Type from Column Stacked to Percent Stacked
    Then the chart type is changed

  Scenario: AOOTest-304 Create Column Chart in SC
    Given I double click the chart to enter edit mode
    When I change the Chart Type from Column Stacked to Percent Stacked
    Then the chart type is changed

  Scenario: AOOTest-303 Create Column Chart in SC
    Given I double click the chart to enter edit mode
    When I change the Chart Type from Column Stacked to Percent Stacked
    Then the chart type is changed
