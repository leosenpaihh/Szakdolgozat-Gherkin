# Csoport: 47
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html

Feature: Create Column Charts in SC

  Background:
    Given the application is launched
    And a SC document is created

  Scenario: Create and modify a Normal Column Chart
    When I input some data in several columns and rows
    And I select the data and from menu 'Insert-)Chart' and then click 'Finish' button
    Then a default Normal Column chart is created
    And I double click the chart to make sure it is in edit mode
    Then the chart type is changed
    And I change Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed
    And I choose the 3D chart option
    And I check '3D Look' and choose 'Simple' and select 'Box' for 'Shape' option
    Then the chart type is 'Simple Box'
    And I repeat the previous step, selecting 'Simple' and 'Cylinder' and click 'OK'
    Then the chart type is 'Simple Cylinder'
    And I repeat the previous step, selecting 'Simple' and 'Cone' and click 'OK'
    Then the chart type is 'Simple Cone'
    And I repeat the previous step, selecting 'Simple' and 'Pyramid' and click 'OK'
    Then the chart type is 'Simple Pyramid'

  Scenario: Create and modify another Normal Column Chart
    When I input some data in several columns and rows
    And I select the data and from menu 'Insert-)Chart' and then click 'Finish' button
    Then a default Normal Column chart is created
    And I double click the chart to make sure it is in edit mode
    Then the chart type is changed
    And I change Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed
    And I choose the 3D chart option
    And I check '3D Look' and choose 'Simple' and select 'Box' for 'Shape' option
    Then the chart type is 'Simple Box'
    And I repeat the previous step, selecting 'Simple' and 'Cylinder' and click 'OK'
    Then the chart type is 'Simple Cylinder'
    And I repeat the previous step, selecting 'Simple' and 'Cone' and click 'OK'
    Then the chart type is 'Simple Cone'
    And I repeat the previous step, selecting 'Simple' and 'Pyramid' and click 'OK'
    Then the chart type is 'Simple Pyramid'

  Scenario: Create and modify yet another Normal Column Chart
    When I input some data in several columns and rows
    And I select the data and from menu 'Insert-)Chart' and then click 'Finish' button
    Then a default Normal Column chart is created
    And I double click the chart to make sure it is in edit mode
    Then the chart type is changed
    And I change Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed
    And I choose the 3D chart option
    And I check '3D Look' and choose 'Simple' and select 'Box' for 'Shape' option
    Then the chart type is 'Simple Box'
    And I repeat the previous step, selecting 'Simple' and 'Cylinder' and click 'OK'
    Then the chart type is 'Simple Cylinder'
    And I repeat the previous step, selecting 'Simple' and 'Cone' and click 'OK'
    Then the chart type is 'Simple Cone'
    And I repeat the previous step, selecting 'Simple' and 'Pyramid' and click 'OK'
    Then the chart type is 'Simple Pyramid'
