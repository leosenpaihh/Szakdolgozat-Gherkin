# Csoport: 47
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html

Feature: Create charts in SC documents

  Background:
    Given the application is launched and a SC document is created
    And some data is input in several columns and rows

  Scenario: Create a default column chart
    When the data is selected and Insert Chart is accessed from the menu
    And the Finish button is clicked
    Then a default Normal Column chart is created

  Scenario: Change chart type to Percent Stacked
    Given a default Normal Column chart is created
    When the chart is double-clicked to enter edit mode
    And the Chart Type is changed from Column Stacked to Percent Stacked
    Then the chart type is changed to Percent Stacked

  Scenario Outline: Configure 3D chart shape
    Given a chart is in edit mode
    When the 3D Look option is checked in the Chart Type dialog
    And Simple is chosen
    And the Shape option is set to <shape>
    And OK is clicked
    Then the chart displays as <expected_shape>

    Examples:
      | shape    | expected_shape    |
      | Box      | Simple Box        |
      | Cylinder | Simple Cylinder   |
      | Cone     | Simple Cone       |
      | Pyramid  | Simple Pyramid    |
