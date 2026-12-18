# Csoport: 47
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html

Feature: Create Different Types of Charts in Spreadsheet Application

  Background:
    Given the application is launched
    And a SC document is created

  Scenario Outline: Create and modify a chart
    When I input some data in several columns and rows
    And I select the data and from the menu 'Insert-Chart' and then click 'Finish' button
    Then a default Normal Column chart is created
    And I double click the chart to ensure it is in edit mode
    Then the chart type is changed
    And I change the Chart Type from '<InitialType>' to '<FinalType>'
    Then the chart type is changed
    And for 3D chart
    And in the Chart Type dialog, I check '3D Look' and choose 'Simple' select '<Shape>' for 'Shape' option
    Then '<ExpectedResult>' is displayed

  Examples:
    | InitialType    | FinalType        | Shape    | ExpectedResult   |
    | Column Stacked | Percent Stacked   | Box      | Simple Box:      |
    | Column Stacked | Percent Stacked   | Cylinder  | Simple Cylinder:  |
    | Column Stacked | Percent Stacked   | Cone      | Simple Cone:      |
    | Column Stacked | Percent Stacked   | Pyramid   | Simple Pyramid:   |
