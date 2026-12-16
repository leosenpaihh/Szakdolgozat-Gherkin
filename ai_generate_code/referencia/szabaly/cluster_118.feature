# Cluster: 118
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 118

# Source: AOOTest-296_Chart_DataRange.html
    Scenario: AOOTest-296 Chart DataRange
        Given Launch application open the attached sample file in SC
        When Click empty cell range to create a chart
        When Click Finish button
        When Select a cell in range has data, click 'Insert-)Chart' Select a chart type
        When Switch data range tab page
        When Setting according below pic
        When Setting as below pic
        When Setting as below
        When Setting as below
        When Click Finish
        Then Chart created correctly
