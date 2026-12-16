# Cluster: 32
# AI: OPENAI
# Tesztesetek száma: 4

Feature: High Contrast Schema Inheritance for Charts

  Background:
    Given I go to Control Panel
    And I navigate to Accessibility Options
    And I check the option "Use High Contrast"
    And I click the "Settings" button
    And I select the high contrast scheme "High Contrast White"
    And I click the OK button
    And I click the Apply button

  Scenario Outline: Chart inheritance of high contrast schema
    Given I create a new document and input data
    When I create a chart of type <chartType>
    Then I check the <chartType> chart icon inherits high contrast scheme "High Contrast White"
    And I click OK
    Then I check the <chartType> chart inherits high contrast scheme "High Contrast White"
    When I repeat the previous steps
    Then I check the high contrast scheme "High Contrast Black(Extra Large)" is inherited
    When I repeat the previous steps
    Then I check the system color scheme with Extra Large Font size can be inherited

  Examples:
    | chartType           |
    | Bubble              |
    | Net -Filled         |
    | Asian Typography     |

  Scenario: Context menu chart inheritance of high contrast schema
    Given I create a new document and input data
    When I create a chart using the data
    Then I check the Bubble chart icon inherits high contrast scheme "High Contrast White"
    When I double click the chart to enter edit mode
    And I randomly select a chart element and right click mouse
    Then I check context menu inherits high contrast scheme "High Contrast White"
    And I check the sensitive toolbar
    Then it can inherit the current high contrast scheme
    When I repeat the previous steps
    Then I check the high contrast scheme "High Contrast Black(Extra Large)" is inherited
    When I repeat the previous steps
    Then I check the system color scheme with Extra Large Font size can be inherited