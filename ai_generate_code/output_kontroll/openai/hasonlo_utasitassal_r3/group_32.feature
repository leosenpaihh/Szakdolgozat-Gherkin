# Csoport: 32
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html

Feature: High Contrast Schema Inheritance for Charts

  Background:
    Given I go to Control Panel and select Accessibility Options
    And on the Display tab, I check the option 'Use High Contrast'
    And I click the 'Settings' button and select the high contrast scheme 'High Contrast White'
    And I click the OK button and then the Apply button

  Scenario Outline: Chart inherits high contrast schema
    Given I create a new document and input some data
    When I select the input data and click Create chart, on chart type page I select <chart_type>
    Then I check <chart_type> chart icon inherits high contrast scheme 'High Contrast White'
    And I click Ok
    Then <chart_type> chart is created, check it inherits high contrast scheme 'High Contrast White'
    When I repeat the steps to check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
    When I repeat the steps to check the system color scheme with Extra Large Font size can be inherited

  Examples:
    | chart_type            |
    | Bubble                |
    | Net -Filled          |
    | Bubble with title     |

  Scenario: Asian Typography page inherits high contrast schema
    Given I create a new document and input some data
    When I create a chart and insert a title
    Then I check Bubble chart icon inherits high contrast scheme 'High Contrast White'
    And I double click the chart to enter edit mode
    When I select the title and from the context menu select format title, go to Asian Typography page
    Then I check it inherits high contrast scheme 'High Contrast White'
    When I repeat the steps to check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
