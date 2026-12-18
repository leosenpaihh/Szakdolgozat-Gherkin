# Cluster: 180
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 180
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-292_Chart_can_be_refreshed_automatically_for_data_change.html
Feature: Automatic Chart Refresh for Data Change

  Background:
    Given a spreadsheet file is created
    And data is input from A1 to C4
    And the data area is selected and a chart is created

  Scenario: Refreshing chart after data change
    When the data in each cell of the chart data area is changed
    Then the chart can be refreshed accordingly

