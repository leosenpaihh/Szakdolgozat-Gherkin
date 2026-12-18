# Csoport: 47
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html

Feature: Create Charts in Spreadsheet Application

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And sample data is inputted in several columns and rows

  Scenario Outline: Creating a Chart
    When I select the data and from the menu 'Insert->Chart' and click the 'Finish' button
    Then a default Normal Column chart is created
    And I double click the chart to ensure it is in edit mode
    And I change the Chart Type from '<Initial Type>' to '<Final Type>'
    Then the chart type is changed
    And I check the '3D Look' in the Chart Type dialog
    And I choose '<3D Type>' for the Shape option
    Then the chart displays as '<Expected Result>'

  Examples:
    | Initial Type        | Final Type          | 3D Type     | Expected Result    |
    | Column Stacked      | Percent Stacked     | Simple Box  | Simple Box:        |
    | Column Stacked      | Percent Stacked     | Simple Cylinder | Simple Cylinder:  |
    | Column Stacked      | Percent Stacked     | Simple Cone | Simple Cone:       |
    | Column Stacked      | Percent Stacked     | Simple Pyramid | Simple Pyramid:   |
