# Cluster: 180
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 180
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-292_Chart_can_be_refreshed_automatically_for_data_change.html
Feature: Chart Refresh on Data Change

Scenario: Chart is refreshed automatically when data changes
  Given a spreadsheet file has been created
  And data has been input from A1 to C4
  When the data area is selected and a chart is inserted via Insert - Chart
  And the data in each cell in the chart data area is changed
  Then the chart is refreshed accordingly

