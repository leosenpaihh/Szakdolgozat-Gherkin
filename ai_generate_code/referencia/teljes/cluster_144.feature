# Cluster: 144
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 144

# Source: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
    Scenario: AOOTest-736 Chart ContextMenu Y Error Bar
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select one data series and click Right mouse
        Then Pop up context menu
        When Select Create Y Error Bars
        Then Y Error Bars created successfully
        When Select the Y Error Bars and right click mouse
        Then Pop up context menu
        When Select Format Y Error Bars
        Then Pop up Error Bars dialog
        When Make some changes and click ok
        Then Changes applied to mean value line successfully.
        When Repeat step 4 and 5
        When Select Data Range
        Then Pop up data range dialog
        When Make some changes
        Then Changes applied to chart successfully

# Source: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
    Scenario: AOOTest-734 Chart ContextMenu MeanValue Line
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select one data series and click Right mouse
        Then Pop up context menu
        When Select Create Mean Value Line
        Then Mean Value Line created successfully
        When Select the mean value line and right click mouse
        Then Pop up context menu
        When Select Format Mean Value Line
        Then Pop up Mean value Line dialog
        When Make some changes and click ok
        Then Changes applied to mean value line successfully.
        When Repeat step 4 and 5
        When Select Data Range
        Then Pop up data range dialog
        When Make some changes
        Then Changes applied to chart successfully

# Source: AOOTest-726_Chart_ContextMenu_Data_Lable.html
    Scenario: AOOTest-726 Chart ContextMenu Data Lable
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select one data series and click Right mouse
        Then Pop up context menu
        When Select Create data label
        Then Create successfully
        When Select one data label and right click mouse
        Then Pop up context menu
        When Select Format Data Labels
        Then Pop up Data Labels dialog
        When Make some changes and click ok
        Then Data Labels for selected data series are changed successfully.
        When Repeat step 5, select Chart Type
        Then Pop Up Chart Type dialog
        When Change chart type and click OK
        Then Change chart type correctly
