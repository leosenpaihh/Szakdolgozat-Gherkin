# Cluster: 76
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 76
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-297_Chart_DataSeries.html
Feature: Chart Data Series Management

  Background:
    Given the application is launched
    And the sample file is attached

  Scenario: Adding and managing data series for a chart
    When I click the chart icon on the toolbar
    And I select a chart type and click next
    Then I click next on the data range tab page
    And I switch to the data series tab correctly
    When I click Add on the Data series tab page
    Then a series is added correctly
    When I select the new added series in the Data series tab
    And I select name in the Data ranges tab
    And I click the shrink button for 'Range for Name'
    And I select cell C4 on sheet1
    Then C4 is selected correctly
    And the data series name changes to the value of cell C4
    When I click Y-Values in Data Ranges
    And I click the shrink button for 'Range for Y-Values'
    And I select cell C5:C6 on sheet1
    Then the series is configured correctly
    When I repeat the process to add series using Range 'E4:E8'
    Then the result is correct
    When I repeat the process to add series using Range 'G15:G18'
    Then the result is correct
    When I repeat the process to add a series
    When I select the new added series in the Data series tab
    And I select name in the Data ranges tab
    And I click the shrink button for 'Range for Name'
    And I select cell J9:J12 on sheet1
    Then the series name is displayed correctly
    When I select a series (not the first series) and click the Up arrow
    Then the series moves up correctly
    When I select a series (not the last series) and click the Down arrow
    Then the series moves down correctly
    When I select a series and click remove
    Then the removal is correct
    When I click finish
    Then the chart is created correctly

