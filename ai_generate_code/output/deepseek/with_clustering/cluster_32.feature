# Cluster: 32
# AI: DEEPSEEK
# Tesztesetek száma: 4

Feature: High contrast schema inheritance in charts

Background:
Given the system high contrast option "Use High Contrast" is enabled with scheme "High Contrast White"

Scenario Outline: Bubble chart inherits high contrast schema
Given a new spreadsheet document with data
When the user selects the data and creates a <chartType> chart
And clicks OK
Then the <chartType> chart inherits the high contrast scheme "<scheme>"
Examples:
| chartType  | scheme                              |
| Bubble     | High Contrast White                 |
| Bubble     | High Contrast Black(Extra Large)    |
| Bubble     | System color scheme Extra Large Font|
| Net Filled | High Contrast White                 |
| Net Filled | High Contrast Black(Extra Large)    |
| Net Filled | System color scheme Extra Large Font|

Scenario Outline: Context menu of chart inherits high contrast schema
Given a chart created from data
When the user double-clicks the chart to enter edit mode
And randomly selects a chart element and right-clicks
Then the context menu inherits the high contrast scheme "<scheme>"
And the sensitive toolbar inherits the current high contrast scheme
Examples:
| scheme                              |
| High Contrast White                 |
| High Contrast Black(Extra Large)    |
| System color scheme Extra Large Font|

Scenario Outline: Asian Typography page inherits high contrast schema
Given a chart created from data with a title inserted
When the user double-clicks the chart to enter edit mode
And selects the title and opens Format Title from the context menu
And navigates to the Asian Typography page
Then the Asian Typography page inherits the high contrast scheme "<scheme>"
Examples:
| scheme                              |
| High Contrast White                 |
| High Contrast Black(Extra Large)    |