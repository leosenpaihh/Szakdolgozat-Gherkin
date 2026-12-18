# Cluster: 32
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 4

Feature: Cluster 32

# Source: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
    Scenario: AOOTest-721 Chart Bubble High Contrast schema is inherited
        Given New a sc document and create some data
        When Select the input data and click Create chart, on chart type page select bubble
        Then Check Bubble chart icon inherit high contrast scheme 'High Contrast White'
        When Click Ok
        Then Bubble chart is create, check bubble inherit high contrast scheme 'High Contrast White'
        When Repeat step 2-3
        Then To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited.
        When Repeat step 2-3.
        Then To check the system color scheme with Extra Large Font size can be inherited.

# Source: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
    Scenario: AOOTest-293 Chart Context Contrast schema is inherited
        Given New a sc document and create some data
        When Using the data create a chart
        Then Check Bubble chart icon inherit high contrast scheme 'High Contrast White'
        When Double click the chart, enter edit mode
        When Random select a chart element and right click mouse,
        Then Check context menu inherit high contrast scheme 'High Contrast White'
        When Check the sensitive toolbar.
        Then It can inherit current high contrast scheme.
        When Repeat step 3-5.
        Then To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited.
        When Repeat step 3-5.
        Then To check the system color scheme with Extra Large Font size can be inherited.

# Source: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
    Scenario: AOOTest-299 Chart Net High Contrast schema is inherited
        Given New a sc document and create some data
        When Select the input data and click Create chart, on chart type page select Net -Filled
        Then Check Net chart icon inherit high contrast scheme 'High Contrast White'
        When Click Ok
        Then Net Filled chart is create, check bubble inherit high contrast scheme 'High Contrast White'
        When Repeat step 2-3
        Then To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited.
        When Repeat step 2-3.
        Then To check the system color scheme with Extra Large Font size can be inherited.

# Source: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
    Scenario: AOOTest-310 WindowsChart AsianTypography highcontrast schema is inherited
        Given New a sc document and create some data
        When Using the data create a chart and insert a title
        Then Check Bubble chart icon inherit high contrast scheme 'High Contrast White'
        When Double click the chart, enter edit mode,
        When select the title and from context menu select format title, got to Asian Typography page
        Then Check it inherit high contrast scheme 'High Contrast White'
        When Repeat step 3-4
        Then To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited.
