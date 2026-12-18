# Cluster: 76
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 76
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-297_Chart_DataSeries.html
Feature: Chart Data Series Management

  Background:
    Given I launch the application and open the sample file

  Scenario: Create and manage chart data series
    When I click the chart icon on the toolbar
    And I select a chart type and click next
    And I click next on the data range tab
    Then the data series tab is displayed
    When I click Add on the data series tab
    Then a new series is added
    When I select the new series
    And I select Name in the data ranges tab
    And I click the shrink button for Range for Name and select cell C4 on sheet1
    Then C4 is selected and the data series name changes to the value of cell C4
    When I select Y-Values in the data ranges tab
    And I click the shrink button for Range for Y-Values and select cell C5:C6 on sheet1
    And I add a series using range E4:E8
    And I add a series using range G15:G18
    And I select the new series
    And I select Name in the data ranges tab
    And I click the shrink button for Range for Name and select cell J9:J12 on sheet1
    Then the series name is updated
    When I select a series that is not the first and click the Up arrow
    Then the series moves up correctly
    When I select a series that is not the last and click the Down arrow
    Then the series moves down correctly
    When I select a series and click remove
    Then the series is removed correctly
    And I click finish
    Then the chart is created correctly

