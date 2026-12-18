# Csoport: 32
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html

Feature: High Contrast Schema Inheritance

  Background:
    Given Go to Control Panel -) Accessibility Options
    And On the Display tab, check the option 'Use High Contrast'
    And Click the 'Settings' button and select the high contrast scheme 'High Contrast White'
    And Click the OK button and then the Apply button

  Scenario Outline: Check chart inheritance of high contrast schema
    Given New a sc document and create some data
    When <action>
    Then <check>

  Examples:
    | action                                                            | check                                                                   |
    | Select the input data and click Create chart, on chart type page select bubble | Check Bubble chart icon inherit high contrast scheme 'High Contrast White'  |
    | Click Ok                                                        | Bubble chart is created, check bubble inherit high contrast scheme 'High Contrast White' |
    | Repeat step 2-3                                                 | To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited. |
    | Repeat step 2-3                                                 | To check the system color scheme with Extra Large Font size can be inherited. |
    
  Scenario Outline: Check context menu inheritance of high contrast schema
    Given New a sc document and create some data
    When <action>
    Then <check>

  Examples:
    | action                                                            | check                                                                   |
    | Using the data create a chart                                     | Check Bubble chart icon inherit high contrast scheme 'High Contrast White'  |
    | Double click the chart, enter edit mode                          |                                                                          |
    | Random select a chart element and right click mouse              | Check context menu inherit high contrast scheme 'High Contrast White'      |
    | Check the sensitive toolbar                                        | It can inherit current high contrast scheme.                              |
    | Repeat step 3-5                                                 | To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited. |
    | Repeat step 3-5                                                 | To check the system color scheme with Extra Large Font size can be inherited. |

  Scenario Outline: Check Net chart inheritance of high contrast schema
    Given New a sc document and create some data
    When <action>
    Then <check>

  Examples:
    | action                                                            | check                                                                   |
    | Select the input data and click Create chart, on chart type page select Net -Filled | Check Net chart icon inherit high contrast scheme 'High Contrast White'  |
    | Click Ok                                                        | Net Filled chart is created, check net inherit high contrast scheme 'High Contrast White' |
    | Repeat step 2-3                                                 | To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited. |
    | Repeat step 2-3                                                 | To check the system color scheme with Extra Large Font size can be inherited. |

  Scenario Outline: Check Asian Typography page inheritance of high contrast schema
    Given New a sc document and create some data
    When <action>
    Then <check>

  Examples:
    | action                                                            | check                                                                   |
    | Using the data create a chart and insert a title                | Check Bubble chart icon inherit high contrast scheme 'High Contrast White'  |
    | Double click the chart, enter edit mode                          |                                                                          |
    | select the title and from context menu select format title, go to Asian Typography page | Check it inherit high contrast scheme 'High Contrast White'               |
    | Repeat step 3-4                                                 | To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited. |
