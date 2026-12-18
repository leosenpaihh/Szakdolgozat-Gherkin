# Cluster: 181
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 181
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-305_The_name_of_hidden_data_series_is_correct_in_Chart_element_selector.html
Feature: Chart Element Selector

  Background:
    Given I create a chart in Spreadsheet
    And I hide some columns in the chart data source

  Scenario: Verify the name of hidden data series in Chart element selector
    When I double click to activate the chart
    Then the items in the drop-down list of Chart element selector should show the name of hidden data series correctly

