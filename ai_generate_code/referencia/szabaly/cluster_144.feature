# Cluster: 144
# Referencia: szabalyalapu
# Tesztesetek száma: 3

Feature: Cluster 144

# Source: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
    Scenario: AOOTest-736 Chart ContextMenu Y Error Bar
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select one data series and click Right mouse
        When Select Create Y Error Bars
        When Select the Y Error Bars and right click mouse
        When Select Format Y Error Bars
        When Make some changes and click ok
        When Repeat step 4 and 5
        When Select Data Range
        When Make some changes
        Then Changes applied to chart successfully

# Source: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
    Scenario: AOOTest-734 Chart ContextMenu MeanValue Line
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select one data series and click Right mouse
        When Select Create Mean Value Line
        When Select the mean value line and right click mouse
        When Select Format Mean Value Line
        When Make some changes and click ok
        When Repeat step 4 and 5
        When Select Data Range
        When Make some changes
        Then Changes applied to chart successfully

# Source: AOOTest-726_Chart_ContextMenu_Data_Lable.html
    Scenario: AOOTest-726 Chart ContextMenu Data Lable
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Select one data series and click Right mouse
        When Select Create data label
        When Select one data label and right click mouse
        When Select Format Data Labels
        When Make some changes and click ok
        When Repeat step 5, select Chart Type
        When Change chart type and click OK
        Then Change chart type correctly
