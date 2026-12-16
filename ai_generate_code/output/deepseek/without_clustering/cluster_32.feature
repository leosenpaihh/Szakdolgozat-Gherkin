# Cluster: 32
# AI: DEEPSEEK
# Tesztesetek száma: 4

# Source: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
Feature: Chart Bubble High Contrast schema inheritance

Scenario: Bubble chart inherits high contrast schema
  Given Go to Control Panel - Accessibility Options
  And On the Display tab, check the option 'Use High Contrast'
  And Click the 'Settings' button and select the high contrast scheme 'High Contrast White'
  And Click the OK button and then the Apply button
  When New a sc document and create some data
  And Select the input data and click Create chart, on chart type page select bubble
  Then Check Bubble chart icon inherit high contrast scheme 'High Contrast White'
  When Click Ok
  Then Bubble chart is create, check bubble inherit high contrast scheme 'High Contrast White'
  When Repeat step 2-3
  Then To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
  When Repeat step 2-3
  Then To check the system color scheme with Extra Large Font size can be inherited

# Source: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
Feature: Chart Context Contrast schema inheritance

Scenario: Context menu chart is inherit high contrast schema
Given I go to Control Panel - Accessibility Options
And on the Display tab I check the option 'Use High Contrast'
And I click the 'Settings' button and select the high contrast scheme 'High Contrast White'
And I click the OK button and then the Apply button
When I create a new sc document and create some data
And using the data I create a chart
Then the Bubble chart icon inherits high contrast scheme 'High Contrast White'
When I double click the chart and enter edit mode
And I randomly select a chart element and right click mouse
Then the context menu inherits high contrast scheme 'High Contrast White'
And the sensitive toolbar inherits the current high contrast scheme
When I repeat steps 3-5
Then the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
When I repeat steps 3-5
Then the system color scheme with Extra Large Font size is inherited

# Source: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
Feature: Chart Net High Contrast schema is inherited

  Scenario: Bubble chart inherits high contrast schema
    Given I go to Control Panel and open Accessibility Options
    And on the Display tab I check the option 'Use High Contrast'
    And I click the 'Settings' button and select the high contrast scheme 'High Contrast White'
    And I click the OK button and then the Apply button
    When I create a new sc document and create some data
    And I select the input data and click Create chart
    And on chart type page I select Net -Filled
    Then the Net chart icon inherits high contrast scheme 'High Contrast White'
    When I click Ok
    Then the Net Filled chart is created and the bubble inherits high contrast scheme 'High Contrast White'
    When I repeat step 2-3
    Then the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
    When I repeat step 2-3
    Then the system color scheme with Extra Large Font size is inherited

# Source: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
Feature: Asian Typography page inherits high contrast schema

Scenario: Verify Asian Typography page inherits high contrast schema
  Given I go to Control Panel - Accessibility Options
  And on the Display tab, I check the option 'Use High Contrast'
  And I click the 'Settings' button and select the high contrast scheme 'High Contrast White'
  And I click the OK button and then the Apply button
  When I create a new sc document and create some data
  And using the data I create a chart and insert a title
  Then the Bubble chart icon inherits high contrast scheme 'High Contrast White'
  When I double click the chart and enter edit mode
  And I select the title and from context menu select format title and go to Asian Typography page
  Then it inherits high contrast scheme 'High Contrast White'
  When I repeat the previous steps
  Then the high contrast scheme 'High Contrast Black(Extra Large)' is inherited

