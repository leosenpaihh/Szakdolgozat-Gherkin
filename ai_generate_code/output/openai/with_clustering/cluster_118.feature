# Cluster: 118
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 118
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-296_Chart_DataRange.html
Feature: Chart Creation in Application

  Background:
    Given the application is launched and the sample file is opened

  Scenario: Create a chart from an empty cell range
    When I click on an empty cell range to create a chart
    Then an empty chart should be created

  Scenario: Create a chart from a data range
    Given I select a cell in a range with data
    When I click 'Insert' and select a chart type
    Then I should switch to the data range tab page

  Scenario: Setting the chart
    When I set the chart according to the specified image
    Then the result should match the above picture

  Scenario: Additional settings for the chart
    When I set the chart as specified below
    Then the result should match as below

  Scenario: Finalize chart creation
    When I click Finish
    Then the chart should be created correctly

