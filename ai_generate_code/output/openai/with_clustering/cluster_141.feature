# Cluster: 141
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 141
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-301_Chart_Wizard_SC.html
Feature: Chart Wizard Functionality

  Background:
    Given the application is launched and a SC document is created

  Scenario: Create and configure a chart
    When I input some data in several columns and rows
    And I select the data and click the menu 'insert->Chart' or the Create chart icon on the toolbar
    And I randomly select a chart type and a chart
    And I click Next
    Then I should be switched to the data range tab
    When I click Next on the Data range tab
    Then I should be switched to the Data series tab
    When I click the Add button on the data series tab
    Then a data series should be added correctly
    When I click the shrink button for 'Range for Name' and select a data source
    Then the data source should be selected correctly
    When I select an existing data series and click the Remove button
    Then the data series should be removed correctly
    When I click the Up arrow on the data series tab
    Then the selected data series should move up correctly
    When I click the Down arrow on the data series tab
    Then the selected data series should move down correctly
    When I click Next on the Data series tab
    Then I should be switched to the chart elements tab
    When I input content for the edit text on this dialog
    Then the input should be correct
    When I select a different radio box for the display Legend, such as top or bottom
    Then I should select correctly
    When I click Finish
    Then the chart should be created correctly according to the above settings

