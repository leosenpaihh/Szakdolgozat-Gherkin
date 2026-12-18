# Cluster: 161
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 161
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-634_Chart_NetFilled_003.html
Feature: Test chart type Filled can create correctly in Text Document

Scenario: Create and verify Net Filled chart in Text Document
Given a Text Document is created and a chart is created
When the chart is double clicked to enter edit mode and chart type is selected from the context menu
And Net - Filled is selected on the chart type dialog and Ok is clicked
Then the chart is shown as expected
When the chart type dialog is opened again and Net - Filled is selected with Stack Series checked and Ok is clicked
Then the chart is shown as expected
When the chart type dialog is opened again and Percent is checked and Ok is clicked
Then the chart is shown as expected
When the file is saved to odt and doc format respectively and reopened in AOO
Then the chart is shown correctly
When the doc format file is opened in MS Office
Then the chart is shown correctly

