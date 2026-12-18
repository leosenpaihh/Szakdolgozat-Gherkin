# Csoport: 32
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html

Feature: Chart High Contrast Schema Inheritance

Background:
Given the user has enabled High Contrast mode in the Windows Control Panel
And the user has selected a High Contrast scheme

Scenario Outline: Verify bubble chart inherits high contrast schema
Given the user creates a new document with data
When the user creates a bubble chart using the input data
Then the bubble chart icon should inherit the "<scheme>"
And the created bubble chart should inherit the "<scheme>"

Examples:
| scheme |
| High Contrast White |
| High Contrast Black(Extra Large) |
| System color scheme with Extra Large Font size |

Scenario Outline: Verify context menu chart inherits high contrast schema
Given the user creates a new document with data
And the user creates a chart using the data
When the user double clicks the chart to enter edit mode
And the user right clicks a chart element
Then the context menu should inherit the "<scheme>"
And the sensitive toolbar should inherit the "<scheme>"

Examples:
| scheme |
| High Contrast White |
| High Contrast Black(Extra Large) |
| System color scheme with Extra Large Font size |

Scenario Outline: Verify net chart inherits high contrast schema
Given the user creates a new document with data
When the user creates a Net-Filled chart using the input data
Then the Net chart icon should inherit the "<scheme>"
And the created Net-Filled chart should inherit the "<scheme>"

Examples:
| scheme |
| High Contrast White |
| High Contrast Black(Extra Large) |
| System color scheme with Extra Large Font size |

Scenario Outline: Verify Asian Typography page inherits high contrast schema
Given the user creates a new document with data
And the user creates a chart with a title
When the user double clicks the chart to enter edit mode
And the user navigates to the Asian Typography page via the format title dialog
Then the page should inherit the "<scheme>"

Examples:
| scheme |
| High Contrast White |
| High Contrast Black(Extra Large) |
