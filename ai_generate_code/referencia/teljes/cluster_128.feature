# Cluster: 128
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 128

# Source: AOOTest-735_Chart_ContextMenu_TrendLine.html
    Scenario: AOOTest-735 Chart ContextMenu TrendLine
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select one data series and click Right mouse
        Then Pop up context menu
        When Select Create Trend Line
        Then Trend line created successfully
        When Select the trend line and right click mouse
        Then Pop up context menu
        When Select Format Trend Line
        Then Pop up Trend Line dialog
        When Make some changes and click ok
        Then Changes applied to trend line successfully.
        When Repeat step 5, select Create Trend Line Equation
        Then Equation is created correctly
        When Repeat step 5
        Then Check the context menu, change to below
        When Select Format Trend Line Equation
        Then Pop up below picture
        When Make some changes and click OK
        Then Setting applied correctly
        When Repeat step 5 and select Delete Trend Line Equation
        Then Delete correctly
        When Repeat step 5 Select Create R2 and Trend Line Equation
        Then Trend line like below is created
        When Select the Equation text box, and Right click mouse
        Then Pop up context menu
        When Select Delete R2
        Then R2 is delete correctly
        When Repeat step14
        When Select Position and Size
        Then Pop up Position and Size dialog.
        When Make some changes and click ok
        Then Changes applied correctly

# Source: AOOTest-729_Chart_ContextMenu_DataSeries_2.html
    Scenario: AOOTest-729 Chart ContextMenu DataSeries 2
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select data series
        Then Chart area is select correctly. Like below picture
        When Right click mouse
        Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
        When Select Create Trend Line
        Then Pop Up trend Line dialog
        When Make some change and click Ok
        Then Trend line is create for this data series
        When Select this data series again and click right mouse
        Then Pop up context menu, Format Trend Line and Delete Trend Line is added.
        When Select Create Trend Line Equation
        Then A equation is created
        When Repeat step 7
        Then Pop up context menu like below
        When Select Create Mean Value Line
        Then Mean Value line is added.
        When Repeat step 7,
        Then Pop up context menu like below
        When Select Format Mean Value Line
        Then Pop up dialog
        When Make some change and click ok
        Then Setting is applied
        When Repeat step7
        When Select create Y Error Bars
        Then Pop up dialog
        When Make some change and click Ok
        Then setting applied correctly
        When Repeat step 7
        Then Pop Up context menu like below (Delete Trendline should be Delete Trend Line)
        When Select Format Y Error Bars
        Then Pop up Error bars dialog
        When Make some changes and click Ok
        Then Changes applied correctly
        When Repeat step 7, from context menu select Delete Trend Line, Delete Tend Line Equation, Delete Mean Value Line, Delete Y Error Bars respectively
        Then Could delete successfully.
