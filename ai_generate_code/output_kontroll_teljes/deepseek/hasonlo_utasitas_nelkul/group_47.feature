# Csoport: 47
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html

Feature: Create and modify charts in SC documents

  Scenario: AOOTest-302 Create Bire Chart in SC
    Given the application is launched and a SC document is created
    When data is input in several columns and rows
    And the data is selected and Insert->Chart is chosen from the menu and Finish is clicked
    Then a default Normal Column chart is created
    When the chart is double-clicked to ensure it is in edit mode
    Then the chart type is changed
    When the Chart Type is changed from Column Stacked to Percent Stacked
    Then the chart type is changed
    When for 3D chart the 3D Look checkbox is checked and Simple is chosen and Box is selected for Shape in the Chart Type dialog
    Then Simple Box is displayed
    When step 5 is repeated and Simple is selected and Cylinder is selected and OK is clicked
    Then Simple Cylinder is displayed
    When step 5 is repeated and Simple is selected and Cone is selected and OK is clicked
    Then Simple Cone is displayed
    When step 5 is repeated and Simple is selected and Pyramid is selected and OK is clicked
    Then Simple Pyramid is displayed

  Scenario: AOOTest-304 Create Column Chart in SC
    Given the application is launched and a SC document is created
    When data is input in several columns and rows
    And the data is selected and Insert->Chart is chosen from the menu and Finish is clicked
    Then a default Normal Column chart is created
    When the chart is double-clicked to ensure it is in edit mode
    Then the chart type is changed
    When the Chart Type is changed from Column Stacked to Percent Stacked
    Then the chart type is changed
    When for 3D chart the 3D Look checkbox is checked and Simple is chosen and Box is selected for Shape in the Chart Type dialog
    Then Simple Box is displayed
    When step 5 is repeated and Simple is selected and Cylinder is selected and OK is clicked
    Then Simple Cylinder is displayed
    When step 5 is repeated and Simple is selected and Cone is selected and OK is clicked
    Then Simple Cone is displayed
    When step 5 is repeated and Simple is selected and Pyramid is selected and OK is clicked
    Then Simple Pyramid is displayed

  Scenario: AOOTest-303 Create Column Chart in SC
    Given the application is launched and a SC document is created
    When data is input in several columns and rows
    And the data is selected and Insert->Chart is chosen from the menu and Finish is clicked
    Then a default Normal Column chart is created
    When the chart is double-clicked to ensure it is in edit mode
    Then the chart type is changed
    When the Chart Type is changed from Column Stacked to Percent Stacked
    Then the chart type is changed
    When for 3D chart the 3D Look checkbox is checked and Simple is chosen and Box is selected for Shape in the Chart Type dialog
    Then Simple Box is displayed
    When step 5 is repeated and Simple is selected and Cylinder is selected and OK is clicked
    Then Simple Cylinder is displayed
    When step 5 is repeated and Simple is selected and Cone is selected and OK is clicked
    Then Simple Cone is displayed
    When step 5 is repeated and Simple is selected and Pyramid is selected and OK is clicked
    Then Simple Pyramid is displayed
