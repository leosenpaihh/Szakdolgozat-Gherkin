# Cluster: 48
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 48

# Source: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
    Scenario: AOOTest-730 Chart ContextMenu Drawing Object 1
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When Insert a drawing object in Chart area
        Then Insert correctly
        When Select the inserted drawing object and right click Mouse
        Then Pop Up context menu as below picture
        When Select Line
        Then Pop up Line dialog
        When Make some changes and click OK
        Then Changes applied to shape correctly
        When Repeat step 4
        When Select Area
        Then Pop Up Area dialog
        When Make some changes and click OK
        Then changes applied correctly

# Source: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html
    Scenario: AOOTest-731 Chart ContextMenu Drawing Object 2
        Given New a sc document, input some data and create a chart
        When Add chart title, grid, data series etc (All chart element should be enable)
        When New a SD document, create a drawing object, copy this drawing obj to chart in SC (in chart edit mode)
        Then chart is pasted correctly
        When Select the inserted drawing object and right click Mouse
        Then Pop Up context menu as below picture
        When Select Text Object Properties
        Then Pop up text object properties
        When Make some changes and click OK
        Then Changes applied to shape correctly
        When Repeat step 4 and select Position and Size
        Then Pop position and size dialog
        When Make some changes and click OK
        Then Changes applied to shape correctly
