# Cluster: 32
# AI: OPENAI
# Tesztesetek száma: 4

# Source: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
Feature: Bubble chart inherits high contrast schema

  Background: 
    Given I go to Control Panel 
    And I access Accessibility Options 
    And on the Display tab, I check the option 'Use High Contrast' 
    And I click the 'Settings' button 
    And I select the high contrast scheme 'High Contrast White' 
    And I click the OK button 
    And I click the Apply button 

  Scenario: Check Bubble chart icon inherits high contrast scheme 'High Contrast White'
    Given I create a new document and create some data 
    When I select the input data and click 'Create chart' 
    And on the chart type page, I select bubble 
    Then I check Bubble chart icon inherits high contrast scheme 'High Contrast White' 
    And I click Ok 
    Then the bubble chart is created 
    And I check bubble inherits high contrast scheme 'High Contrast White' 

  Scenario: Check bubble chart inherits high contrast scheme 'High Contrast Black(Extra Large)'
    Given I create a new document and create some data 
    When I select the input data and click 'Create chart' 
    And on the chart type page, I select bubble 
    And I click Ok 
    Then the bubble chart is created 
    And I check bubble inherits high contrast scheme 'High Contrast Black(Extra Large)' 

  Scenario: Check system color scheme with Extra Large Font size can be inherited
    Given I create a new document and create some data 
    When I select the input data and click 'Create chart' 
    And on the chart type page, I select bubble 
    And I click Ok 
    Then the bubble chart is created 
    And I check the system color scheme with Extra Large Font size can be inherited

# Source: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
Feature: Context Menu Chart Inheritance of High Contrast Schema

  Background:
    Given the user is on the Control Panel
    And the user navigates to Accessibility Options
    And the user checks the option 'Use High Contrast'
    And the user selects the high contrast scheme 'High Contrast White'
    And the user clicks the OK button
    And the user clicks the Apply button

  Scenario: Chart inherits high contrast schema 'High Contrast White'
    Given the user creates a new document and enters data
    When the user creates a chart using the data
    Then the Bubble chart icon should inherit the high contrast scheme 'High Contrast White'
    When the user double clicks the chart
    Then the user enters edit mode
    When the user randomly selects a chart element and right clicks the mouse
    Then the context menu should inherit the high contrast scheme 'High Contrast White'
    Then the sensitive toolbar should inherit the current high contrast scheme

  Scenario: Chart inherits high contrast schema 'High Contrast Black(Extra Large)'
    Given the user repeats the previous steps
    When the user changes the high contrast scheme to 'High Contrast Black(Extra Large)'
    Then the context menu should inherit the high contrast scheme 'High Contrast Black(Extra Large)'

  Scenario: Chart inherits system color scheme with Extra Large Font size
    Given the user repeats the previous steps
    When the user changes the font size to Extra Large
    Then the chart should inherit the system color scheme with Extra Large Font size

# Source: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
Feature: Chart Net High Contrast Schema Inheritance

  Background: 
    Given the Accessibility Options is configured to use high contrast
    And the high contrast scheme is set to 'High Contrast White'

  Scenario Outline: Verify high contrast schema inheritance for net charts
    Given I create a new document and input data
    When I select the input data and create a net - filled chart
    Then the net chart should inherit the high contrast scheme "<contrast_scheme>"
    
    Examples:
      | contrast_scheme                  |
      | High Contrast White              |
      | High Contrast Black (Extra Large)|
  
  Scenario: Verify system color scheme with Extra Large Font size inheritance
    Given I create a new document and input data
    When I select the input data and create a net - filled chart
    Then the net chart should inherit the system color scheme with Extra Large Font size

# Source: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
Feature: Test Asian Typography page is inherit high contrast schema

  Background:
    Given I go to Control Panel
    And I navigate to Accessibility Options
    And I select the Display tab
    And I check the option 'Use High Contrast'
    And I click the 'Settings' button
    And I select the high contrast scheme 'High Contrast White'
    And I click the OK button
    And I click the Apply button

  Scenario: Verify Bubble chart icon inherits high contrast scheme 'High Contrast White'
    Given I create a new document and add some data
    When I create a chart using the data and insert a title
    Then I check that the Bubble chart icon inherits the high contrast scheme 'High Contrast White'
    
  Scenario: Verify title on chart inherits high contrast scheme 'High Contrast White'
    Given I double click the chart to enter edit mode
    When I select the title and from the context menu select format title
    And I go to the Asian Typography page
    Then I check that the title inherits the high contrast scheme 'High Contrast White'

  Scenario: Verify title on chart inherits high contrast scheme 'High Contrast Black(Extra Large)'
    Given I double click the chart to enter edit mode
    When I select the title and from the context menu select format title
    And I go to the Asian Typography page
    Then I check that the title inherits the high contrast scheme 'High Contrast Black(Extra Large)'

