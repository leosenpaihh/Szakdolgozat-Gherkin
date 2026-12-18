# Cluster: 190
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 190

# Source: AOOTest-322_CoreFunctionFilter-Standard_Filterwith_chart.html
    Scenario: AOOTest-322 CoreFunctionFilter-Standard Filterwith chart
        Given Input a list of numbers in a column and a label in the first cell of the data range.Then select all of them.
        When Click the menu 'Create -) Chart'.
        Then A dialog appears.
        When Click 'Finish' button.
        Then The chart depending on the data range is created.
        When Select the data range.
        When Click 'Data -) Filter -) Standard Filter'.
        Then The 'Standard Filter' dialog appears.
        When Set the filter criteria.
        When Click 'OK' button.
        Then Only the numbers that comply the filter criteria are displayed and the chart object is updated too.
