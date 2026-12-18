# Csoport: 32
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html

Feature: High Contrast Schema Inheritance in Charts

Background:
Given the user has enabled High Contrast in the Windows Control Panel

Scenario Outline: Inherit high contrast schema in chart components
Given a new spreadsheet document is created with data
When the user selects the data and creates a "<chart_type>" chart
And the user verifies the chart icon inherits the "<schema>"
And the user confirms the chart creation
Then the "<element>" should inherit the "<schema>"

Examples:
| chart_type | schema | element |
| Bubble | High Contrast White | Bubble chart |
| Bubble | High Contrast Black(Extra Large) | Bubble chart |
| Bubble | System color scheme with Extra Large Font | Bubble chart |
| Net -Filled | High Contrast White | Net Filled chart |
| Net -Filled | High Contrast Black(Extra Large) | Net Filled chart |
| Net -Filled | System color scheme with Extra Large Font | Net Filled chart |

Scenario Outline: Inherit high contrast schema in chart context menu and toolbar
Given a new spreadsheet document with chart data
And a chart is created
When the user enters edit mode
And the user interacts with the "<ui_element>"
Then the "<ui_element>" should inherit the "<schema>"

Examples:
| ui_element | schema |
| context menu | High Contrast White |
| sensitive toolbar | High Contrast White |
| context menu | High Contrast Black(Extra Large) |
| sensitive toolbar | High Contrast Black(Extra Large) |
| context menu | System color scheme with Extra Large Font |
| sensitive toolbar | System color scheme with Extra Large Font |

Scenario Outline: Inherit high contrast schema in Asian Typography page
Given a new spreadsheet document with chart data
And a chart with a title is created
When the user enters edit mode
And the user opens the Asian Typography page for the chart title
Then the Asian Typography page should inherit the "<schema>"

Examples:
| schema |
| High Contrast White |
| High Contrast Black(Extra Large) |
