# Csoport: 47
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html

Feature: Chart Creation in SC Document

  Background: 
    Given the application is launched
    And a SC document is created
    And data is input in several columns and rows

  Scenario Outline: Create different types of charts
    When the data is selected 
    And from the menu 'Insert' select 'Chart' and click 'Finish' 
    Then a default Normal Column chart is created
    And the chart is double clicked to ensure it is in edit mode
    Then the chart type is changed
    When the Chart Type is changed from '<Initial Type>' to '<Final Type>'
    Then the chart type is changed
    And I select 'Simple' with '<Shape>' option in the Chart Type dialog
    Then a '<Expected Result>' is displayed

  Examples:
    | Initial Type      | Final Type          | Shape      | Expected Result    |
    | Column Stacked    | Percent Stacked     | Box        | Simple Box:        |
    | Column Stacked    | Percent Stacked     | Cylinder    | Simple Cylinder:    |
    | Column Stacked    | Percent Stacked     | Cone       | Simple Cone:       |
    | Column Stacked    | Percent Stacked     | Pyramid    | Simple Pyramid:     |
