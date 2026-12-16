# Cluster: 32
# AI: GEMINI
# Tesztesetek száma: 4

Feature: Chart high contrast schema inheritance

Background:
Given the user has enabled High Contrast mode in the system Control Panel
And the user has selected the High Contrast scheme "High Contrast White"

Scenario Outline: Verify chart components inherit the high contrast schema
Given a new document with created data
When the user creates a "<chart_type>" chart using the data
Then the chart icon should inherit the "<scheme>" high contrast schema
And the created chart should inherit the "<scheme>" high contrast schema

Examples:
| chart_type | scheme |
| Bubble | High Contrast White |
| Bubble | High Contrast Black(Extra Large) |
| Bubble | System color scheme with Extra Large Font |
| Net -Filled | High Contrast White |
| Net -Filled | High Contrast Black(Extra Large) |
| Net -Filled | System color scheme with Extra Large Font |

Scenario Outline: Verify context menu and UI elements inherit high contrast schema
Given a new document with created data
And the user has created a chart
When the user enters chart edit mode
And the user performs an action on a chart element
Then the "<element>" should inherit the "<scheme>" high contrast schema

Examples:
| element | scheme |
| context menu | High Contrast White |
| sensitive toolbar | High Contrast White |
| context menu | High Contrast Black(Extra Large) |
| sensitive toolbar | High Contrast Black(Extra Large) |
| context menu | System color scheme with Extra Large Font |
| sensitive toolbar | System color scheme with Extra Large Font |

Scenario Outline: Verify Asian Typography page inherits high contrast schema
Given a new document with created data
And the user has created a chart with a title
When the user enters edit mode
And the user navigates to the Asian Typography page via the format title dialog
Then the page should inherit the "<scheme>" high contrast schema

Examples:
| scheme |
| High Contrast White |
| High Contrast Black(Extra Large) |