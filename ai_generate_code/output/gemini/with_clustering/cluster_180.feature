# Cluster: 180
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 180
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-292_Chart_can_be_refreshed_automatically_for_data_change.html
Feature: Chart can be refreshed automatically for data change

Scenario: Verify chart refreshes when source data is updated
Given I have created a spreadsheet file
And I have input data from A1 to C4
And I have selected the data area
And I have selected Insert - Chart to create a chart
When I change the data in any cell within the chart data area
Then the chart is refreshed accordingly

