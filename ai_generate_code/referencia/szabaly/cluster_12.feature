# Cluster: 12
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 12

# Source: AOOTest-727_Chart_ContextMenu_DataPoint.html
    Scenario: AOOTest-727 Chart ContextMenu DataPoint
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select chart data point
        When Right click mouse
        When Select Format Data Point
        When Make some setting on Data Point dialog and click ok
        When Repeat step 3 and step 4
        When Select Create Single Data Label
        When Select the data point which select in step3 again, right click mouse
        When Select Format Single Data Label
        When Make some changes and click oK
        When Repeat step 9
        When Select Delete Single Data Label
        When Repeat step9
        When Select Reset Data Point
        Then Data point ret correctly.

# Source: AOOTest-728_Chart_ContextMenu_DataSeries.html
    Scenario: AOOTest-728 Chart ContextMenu DataSeries
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select data series
        When Right click mouse
        When Select Format Data Series
        When Make some setting on this dialog and click ok
        When Select one data series in Legend area
        When Right click mouse
        When Select Format Data Series
        When Make some setting on this dialog
        When Repeat step 3 and Step 4
        When Select Create Data Labels
        When Select the data series which selected in step11 again and right click mouse
        Then Pop up menu like below . There is Delete Data labels is added.
