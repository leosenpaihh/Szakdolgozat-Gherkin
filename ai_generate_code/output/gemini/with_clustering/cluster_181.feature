# Cluster: 181
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 181
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-305_The_name_of_hidden_data_series_is_correct_in_Chart_element_selector.html
Feature: Verify hidden data series name in Chart element selector

  Scenario: The name of hidden data series is correct in Chart element selector
    Given I have created a chart in the Spreadsheet
    When I hide a column in the chart data source
    And I double click to activate the chart
    Then the name of the hidden data series should be shown correctly in the drop-down list of the Chart element selector

