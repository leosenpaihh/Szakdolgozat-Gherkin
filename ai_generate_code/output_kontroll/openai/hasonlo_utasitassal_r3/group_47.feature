# Csoport: 47
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html

Feature: Create Charts in SC Document

  Background:
    Given the application is launched
    And a SC document is created
    And data is input in several columns and rows

  Scenario Outline: Create a chart and change types
    When I select the data and from the menu 'Insert-)Chart' click 'Finish' 
    Then a default Normal Column chart is created
    And I double click the chart to make sure it is in edit mode
    And I change the Chart Type from '<Initial Type>' to '<Final Type>'
    And I check '3D Look' and choose 'Simple' select '<Shape>' for 'Shape' option
    Then the chart type is changed to '<Expected Result>'

  Examples:
    | Initial Type      | Final Type         | Shape    | Expected Result   |
    | Column Stacked    | Percent Stacked     | Box      | Simple Box:       |
    | Column Stacked    | Percent Stacked     | Cylinder  | Simple Cylinder:   |
    | Column Stacked    | Percent Stacked     | Cone      | Simple Cone:      |
    | Column Stacked    | Percent Stacked     | Pyramid   | Simple Pyramid:    |
