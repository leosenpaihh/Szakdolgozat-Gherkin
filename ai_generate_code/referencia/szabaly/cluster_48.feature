# Cluster: 48
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 48

# Source: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
    Scenario: AOOTest-730 Chart ContextMenu Drawing Object 1
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Insert a drawing object in Chart area
        When Select the inserted drawing object and right click Mouse
        When Select Line
        When Make some changes and click OK
        When Repeat step 4
        When Select Area
        When Make some changes and click OK
        Then changes applied correctly

# Source: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html
    Scenario: AOOTest-731 Chart ContextMenu Drawing Object 2
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When New a SD document, create a drawing object, copy this drawing obj to chart in SC (in chart edit mode)
        When Select the inserted drawing object and right click Mouse
        When Select Text Object Properties
        When Make some changes and click OK
        When Repeat step 4 and select Position and Size
        When Make some changes and click OK
        Then Changes applied to shape correctly
