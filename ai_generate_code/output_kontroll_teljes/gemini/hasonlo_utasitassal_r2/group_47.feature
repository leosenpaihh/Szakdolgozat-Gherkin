# Csoport: 47
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html

Feature: Create charts in Spreadsheet

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data is input into several columns and rows
    And the data is selected
    When I select "Insert" then "Chart" from the menu
    And I click the "Finish" button
    Then a default Normal Column chart is created

  Scenario Outline: Change chart type and apply 3D effects
    When I double click the chart to enter edit mode
    And I change the Chart Type from "Column Stacked" to "Percent Stacked"
    And I open the Chart Type dialog
    And I check "3D Look"
    And I choose "Simple" for the 3D look
    And I select "<Shape>" for the shape option
    And I click "OK"
    Then the chart type is changed to "Simple <Shape>"

    Examples:
      | Shape    |
      | Box      |
      | Cylinder |
      | Cone     |
      | Pyramid  |
