# Cluster: 180
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 180

# Source: AOOTest-292_Chart_can_be_refreshed_automatically_for_data_change.html
    Scenario: AOOTest-292 Chart can be refreshed automatically for data change
        Given Create a spreadsheet file
        When Input data, e.g. input data from A1 to C4.
        When Select the data area, select Insert -) Chart to create chart.
        When Change data in each cell in chart data area.
        Then The chart can be refreshed accordingly.
