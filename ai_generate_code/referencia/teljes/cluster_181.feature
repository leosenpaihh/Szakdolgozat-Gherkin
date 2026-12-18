# Cluster: 181
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 181

# Source: AOOTest-305_The_name_of_hidden_data_series_is_correct_in_Chart_element_selector.html
    Scenario: AOOTest-305 The name of hidden data series is correct in Chart element selector
        Given Create a chart in Spreadsheet.
        When Hide some column in chart data source.
        When Double click to activate the chart, check the items in drop-down list of Chart element selector.
        Then The name of hidden data series will be shown correctly.
