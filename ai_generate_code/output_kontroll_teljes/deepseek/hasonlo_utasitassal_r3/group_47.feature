# Csoport: 47
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html

Feature: Create charts in SC document

  Background:
    Given the application is launched and a SC document is created
    And some data is input in several columns and rows
    And the data is selected and from menu 'Insert->Chart' the 'Finish' button is clicked
    Then a default Normal Column chart is created

  Scenario: Create Bire Chart in SC
    Given the chart is double-clicked to ensure it is in edit mode
    When the Chart Type is changed from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed
    When the '3D Look' checkbox is checked and 'Simple' is chosen with 'Box' for 'Shape' option
    Then Simple Box is displayed
    When the 'Simple' option is selected with 'Cylinder' and 'OK' is clicked
    Then Simple Cylinder is displayed
    When the 'Simple' option is selected with 'Cone' and 'OK' is clicked
    Then Simple Cone is displayed
    When the 'Simple' option is selected with 'Pyramid' and 'OK' is clicked
    Then Simple Pyramid is displayed

  Scenario: Create Column Chart in SC
    Given the chart is double-clicked to ensure it is in edit mode
    When the Chart Type is changed from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed
    When the '3D Look' checkbox is checked and 'Simple' is chosen with 'Box' for 'Shape' option
    Then Simple Box is displayed
    When the 'Simple' option is selected with 'Cylinder' and 'OK' is clicked
    Then Simple Cylinder is displayed
    When the 'Simple' option is selected with 'Cone' and 'OK' is clicked
    Then Simple Cone is displayed
    When the 'Simple' option is selected with 'Pyramid' and 'OK' is clicked
    Then Simple Pyramid is displayed

  Scenario: Create Column Chart in SC alternative
    Given the chart is double-clicked to ensure it is in edit mode
    When the Chart Type is changed from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed
    When the '3D Look' checkbox is checked and 'Simple' is chosen with 'Box' for 'Shape' option
    Then Simple Box is displayed
    When the 'Simple' option is selected with 'Cylinder' and 'OK' is clicked
    Then Simple Cylinder is displayed
    When the 'Simple' option is selected with 'Cone' and 'OK' is clicked
    Then Simple Cone is displayed
    When the 'Simple' option is selected with 'Pyramid' and 'OK' is clicked
    Then Simple Pyramid is displayed
