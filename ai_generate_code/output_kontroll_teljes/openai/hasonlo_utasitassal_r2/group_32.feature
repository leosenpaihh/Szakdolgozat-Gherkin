# Csoport: 32
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html

Feature: High Contrast Schema Inheritance for Charts

  Background: 
    Given I go to Control Panel 
    And I open Accessibility Options 
    And on the Display tab, I check the option 'Use High Contrast' 
    And I click the 'Settings' button 
    And I select the high contrast scheme 'High Contrast White' 
    And I click the OK button 
    And then I click the Apply button 

  Scenario Outline: Verify bubble chart high contrast schema inheritance
    Given I create a new document and some data
    When I select the input data and create a chart with type <chart_type>
    Then I check that the chart icon inherits high contrast scheme 'High Contrast White'
    And I check that the chart inherits high contrast scheme 'High Contrast Black(Extra Large)' 
    And I check that the system color scheme with Extra Large Font size can be inherited
    
    Examples:
      | chart_type      |
      | Bubble          |
      | Net -Filled     |

  Scenario Outline: Verify context menu high contrast schema inheritance
    Given I create a new document and some data
    When I create a chart using the data
    And I double click the chart to enter edit mode
    And I randomly select a chart element and right-click
    Then I check that the context menu inherits high contrast scheme 'High Contrast White'
    And I check the sensitive toolbar inherits current high contrast scheme
    And I check that the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
    And I check that the system color scheme with Extra Large Font size can be inherited

  Examples:
    | chart_type        |
    | Bubble            |

  Scenario Outline: Verify Asian Typography high contrast schema inheritance
    Given I create a new document and some data
    When I create a chart with a title
    And I double click the chart to enter edit mode
    And I select the title and from context menu select format title, go to Asian Typography page
    Then I check that it inherits high contrast scheme 'High Contrast White'
    And I check that the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
    And I check that the system color scheme with Extra Large Font size can be inherited

  Examples:
    | chart_type        |
    | Bubble            |
