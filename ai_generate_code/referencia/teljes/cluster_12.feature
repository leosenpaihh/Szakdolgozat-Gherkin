# Cluster: 12
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 12

# Source: AOOTest-727_Chart_ContextMenu_DataPoint.html
    Scenario: AOOTest-727 Chart ContextMenu DataPoint
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select chart data point
        Then Chart point is select correctly. Like below picture
        When Right click mouse
        Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
        When Select Format Data Point
        Then Data Point dialog is pop up
        When Make some setting on Data Point dialog and click ok
        Then Setting applied to select column correctly.
        When Repeat step 3 and step 4
        When Select Create Single Data Label
        Then Data Label is created for the select data point
        When Select the data point which select in step3 again, right click mouse
        Then Pop up context menu like below: check: There is
        When Select Format Single Data Label
        Then Pop up below dialog
        When Make some changes and click oK
        Then Setting is applied correctly
        When Repeat step 9
        When Select Delete Single Data Label
        Then Data Label deleted correctly
        When Repeat step9
        When Select Reset Data Point
        Then Data point ret correctly.

# Source: AOOTest-728_Chart_ContextMenu_DataSeries.html
    Scenario: AOOTest-728 Chart ContextMenu DataSeries
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select data series
        Then Chart area is select correctly. Like below picture
        When Right click mouse
        Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
        When Select Format Data Series
        Then Data Series dialog is pop up
        When Make some setting on this dialog and click ok
        Then Setting applied to select Data Series correctly.
        When Select one data series in Legend area
        Then Select as below picture
        When Right click mouse
        Then Pop up below context menu
        When Select Format Data Series
        Then Pop up Data Series dialog
        When Make some setting on this dialog
        Then Setting applied correctly
        When Repeat step 3 and Step 4
        When Select Create Data Labels
        Then Data label is create for the selected data series
        When Select the data series which selected in step11 again and right click mouse
        Then Pop up menu like below . There is Delete Data labels is added.
