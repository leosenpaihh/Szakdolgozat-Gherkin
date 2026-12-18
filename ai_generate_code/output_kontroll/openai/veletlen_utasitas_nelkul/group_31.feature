# Csoport: 31
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html

Feature: Subtotal Calculation and Chart Creation in Spreadsheet Application

  Background:
    Given the application is launched
    
  Scenario: Calculate subtotals from specified range of data
    Given input data into a range of cells from row 1048560 to 1048570
    When I select the area in the sheet that I want to calculate subtotals for
    And I click 'Data -) Subtotals'
    Then the 'Subtotals' dialog appears
    When I select the column that I want to add the subtotals to in the 'Group By' box
    And I select the check boxes for the columns containing the values that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function that I want to use to calculate the subtotals in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options

  Scenario: Create a bar chart in spreadsheet application
    Given I create a SC document
    When I input some data in several columns and rows
    And I select these data and from menu 'Insert-)Chart' and then click 'Finish' button
    Then a default Normal Column chart is created
    When I double-click the chart to make sure it is in edit mode
    Then the chart type is changed
    When I change Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed
    When I check '3D Look' and choose 'Simple' select 'Box' for 'Shape' option
    Then it displays Simple Box
    When I select 'Simple' select 'Cylinder' and click 'OK'
    Then it displays Simple Cylinder
    When I select 'Simple' select 'Cone' and click 'OK'
    Then it displays Simple Cone
    When I select 'Simple' select 'Pyramid' and click 'OK'
    Then it displays Simple Pyramid
