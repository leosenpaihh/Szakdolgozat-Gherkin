# Csoport: 32
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html

Feature: High Contrast Schema Inheritance for Charts

  Background:
    Given Go to Control Panel -) Accessibility Options
    And On the Display tab, check the option 'Use High Contrast'
    And Click the 'Settings' button and select the high contrast scheme 'High Contrast White'
    And Click the OK button and then the Apply button

  Scenario: Bubble chart inherits high contrast schema
    Given New a sc document and create some data
    When Select the input data and click Create chart, on chart type page select bubble
    Then Check Bubble chart icon inherit high contrast scheme 'High Contrast White'
    When Click Ok
    Then Bubble chart is created, check bubble inherit high contrast scheme 'High Contrast White'
    When Repeat step 2-3
    Then Check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
    When Repeat step 2-3
    Then Check the system color scheme with Extra Large Font size can be inherited

  Scenario: Context menu chart inherits high contrast schema
    Given New a sc document and create some data
    When Using the data create a chart
    Then Check Bubble chart icon inherit high contrast scheme 'High Contrast White'
    When Double click the chart, enter edit mode
    And Random select a chart element and right click mouse
    Then Check context menu inherit high contrast scheme 'High Contrast White'
    And Check the sensitive toolbar
    Then It can inherit current high contrast scheme
    When Repeat step 3-5
    Then Check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
    When Repeat step 3-5
    Then Check the system color scheme with Extra Large Font size can be inherited

  Scenario: Net Filled chart inherits high contrast schema
    Given New a sc document and create some data
    When Select the input data and click Create chart, on chart type page select Net -Filled
    Then Check Net chart icon inherit high contrast scheme 'High Contrast White'
    When Click Ok
    Then Net Filled chart is created, check bubble inherit high contrast scheme 'High Contrast White'
    When Repeat step 2-3
    Then Check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
    When Repeat step 2-3
    Then Check the system color scheme with Extra Large Font size can be inherited

  Scenario: Asian Typography page inherits high contrast schema
    Given New a sc document and create some data
    When Using the data create a chart and insert a title
    Then Check Bubble chart icon inherit high contrast scheme 'High Contrast White'
    When Double click the chart, enter edit mode
    And Select the title and from context menu select format title, go to Asian Typography page
    Then Check it inherit high contrast scheme 'High Contrast White'
    When Repeat step 3-4
    Then Check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
