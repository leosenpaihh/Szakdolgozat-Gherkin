# Cluster: 181
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 181
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-305_The_name_of_hidden_data_series_is_correct_in_Chart_element_selector.html
Feature: Chart element selector hidden data series name

Scenario: The name of hidden data series is correct in Chart element selector
  Given a chart is created in Spreadsheet
  When some column in chart data source is hidden
  And the chart is double-clicked to activate it
  Then the items in the drop-down list of Chart element selector are checked
  And the name of hidden data series is shown correctly

