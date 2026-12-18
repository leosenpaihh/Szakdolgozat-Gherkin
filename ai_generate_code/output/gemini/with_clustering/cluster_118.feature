# Cluster: 118
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 118
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-296_Chart_DataRange.html
Feature: Chart Data Range configuration

Scenario: Create and configure a chart with data ranges
Given the application is launched
And the sample file is opened in SC
When I click an empty cell range to create a chart
And I click the Finish button
Then an empty chart is created
When I select a cell range that contains data
And I select Insert then Chart
And I select a chart type
And I switch to the data range tab page
And I configure the settings as specified in the provided documentation
And I click Finish
Then the chart is created correctly

