# Cluster: 161
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 161
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-634_Chart_NetFilled_003.html
Feature: Create Net Filled chart in Text Document

Scenario: Test chart type Filled can create correctly in Text Document
Given I create a new Text Document
And I insert a new chart into the document
When I double click the chart to enter edit mode
And I select chart type from the context menu
And I select Net - Filled in the chart type dialog and click Ok
And I double click the chart to enter edit mode
And I select Net - Filled in the chart type dialog and check Stack Series and click Ok
And I double click the chart to enter edit mode
And I select Net - Filled in the chart type dialog and check Percent and click Ok
And I save the file as odt format
And I save the file as doc format
And I reopen the saved files in AOO
Then the chart should show correctly in AOO
And I open the doc format file in MS Office
Then the chart should show correctly in MS Office

