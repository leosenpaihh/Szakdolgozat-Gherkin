# Csoport: 32
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html

Feature: High Contrast Schema Inheritance in Charts

  Background: 
    Given I go to Control Panel
    And I select Accessibility Options
    And on the Display tab, I check the option 'Use High Contrast'
    And I click the 'Settings' button
    And I select the high contrast scheme 'High Contrast White'
    And I click the OK button
    And I then click the Apply button

  Scenario Outline: Chart creation and high contrast schema check
    Given I create a new document and add some data
    When I <action>
    Then I check <check>

  Examples:
    | action                                                                          | check                                                       |
    | create a bubble chart and check icon inheritance                                | Bubble chart icon inherits high contrast scheme 'High Contrast White' |
    | create a Net-Filled chart and check icon inheritance                           | Net chart icon inherits high contrast scheme 'High Contrast White' |
    | create a chart and insert a title and check icon inheritance                   | Bubble chart icon inherits high contrast scheme 'High Contrast White' |

  Scenario Outline: Context menu and high contrast schema check
    Given I create a new document and add some data
    When I create a chart
    And I double click the chart to enter edit mode
    And I randomly select a chart element and right click
    Then I check context menu inheritance

  Examples:
    | action                                                                          | check                                                       |
    | check context menu inherits high contrast scheme 'High Contrast White'         |                                     |
    | repeat previous steps to check high contrast scheme 'High Contrast Black(Extra Large)' |                   |
    | repeat previous steps to check system color scheme with Extra Large Font size can be inherited |  |

  Scenario Outline: Asian Typography page and high contrast schema check
    Given I create a new document and add some data
    When I create a chart and insert a title
    And I double click the chart to enter edit mode
    And I select the title and from context menu select format title, go to Asian Typography page
    Then I check it inherits the high contrast scheme

  Examples:
    | action                                                                          | check                                                       |
    | check Asian Typography page inherits high contrast scheme 'High Contrast White' |                                   |
    | repeat previous steps to check high contrast scheme 'High Contrast Black(Extra Large)' |                    |
