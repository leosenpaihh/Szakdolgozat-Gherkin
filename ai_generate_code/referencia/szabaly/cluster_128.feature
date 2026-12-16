# Cluster: 128
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 128

# Source: AOOTest-735_Chart_ContextMenu_TrendLine.html
    Scenario: AOOTest-735 Chart ContextMenu TrendLine
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select one data series and click Right mouse
        When Select Create Trend Line
        When Select the trend line and right click mouse
        When Select Format Trend Line
        When Make some changes and click ok
        When Repeat step 5, select Create Trend Line Equation
        When Repeat step 5
        When Select Format Trend Line Equation
        When Make some changes and click OK
        When Repeat step 5 and select Delete Trend Line Equation
        When Repeat step 5 Select Create R2 and Trend Line Equation
        When Select the Equation text box, and Right click mouse
        When Select Delete R2
        When Repeat step14
        When Select Position and Size
        When Make some changes and click ok
        Then Changes applied correctly

# Source: AOOTest-729_Chart_ContextMenu_DataSeries_2.html
    Scenario: AOOTest-729 Chart ContextMenu DataSeries 2
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select data series
        When Right click mouse
        When Select Create Trend Line
        When Make some change and click Ok
        When Select this data series again and click right mouse
        When Select Create Trend Line Equation
        When Repeat step 7
        When Select Create Mean Value Line
        When Repeat step 7,
        When Select Format Mean Value Line
        When Make some change and click ok
        When Repeat step7
        When Select create Y Error Bars
        When Make some change and click Ok
        When Repeat step 7
        When Select Format Y Error Bars
        When Make some changes and click Ok
        When Repeat step 7, from context menu select Delete Trend Line, Delete Tend Line Equation, Delete Mean Value Line, Delete Y Error Bars respectively
        Then Could delete successfully.
