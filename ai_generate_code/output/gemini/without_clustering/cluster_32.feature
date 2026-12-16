# Cluster: 32
# AI: GEMINI
# Tesztesetek száma: 4

# Source: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
Feature: Bubble chart high contrast schema inheritance

Background:
Given the user is on the Control Panel Accessibility Options Display tab
When the user enables Use High Contrast
And the user selects the high contrast scheme High Contrast White
And the user clicks OK and Apply

Scenario Outline: Verify bubble chart inherits system high contrast schema
Given the user creates a new spreadsheet document with data
When the user creates a bubble chart using the input data
Then the bubble chart icon should inherit the <scheme>
And the created bubble chart should inherit the <scheme>

Examples:
| scheme |
| High Contrast White |
| High Contrast Black(Extra Large) |
| System color scheme with Extra Large Font size |

# Source: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
Feature: Context menu chart is inherit high contrast schema

Background:
Given the user is in the Control Panel Accessibility Options
And the user selects Use High Contrast with scheme High Contrast White
And the user applies the settings

Scenario Outline: Verify chart context menu and toolbar inherit high contrast settings
Given a new document is created with data
When a chart is created using the data
And the chart is in edit mode
And a chart element is right-clicked
Then the context menu should inherit the <scheme>
And the sensitive toolbar should inherit the <scheme>

Examples:
| scheme |
| High Contrast White |
| High Contrast Black(Extra Large) |
| System color scheme with Extra Large Font |

# Source: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
Feature: Bubble chart is inherit high contrast schema

Background:
Given the user is in the Control Panel
And the user navigates to Accessibility Options
And the user selects the Display tab
And the user checks the Use High Contrast option
And the user clicks the Settings button
And the user selects the high contrast scheme High Contrast White
And the user clicks the OK button
And the user clicks the Apply button

Scenario Outline: Verify chart inherits high contrast schema
Given a new document is created with data
When the user selects the input data and creates a <chart_type> chart
Then the chart icon should inherit the high contrast scheme <scheme>
And the created chart should inherit the high contrast scheme <scheme>

Examples:
| chart_type | scheme |
| Net -Filled | High Contrast White |
| Net -Filled | High Contrast Black(Extra Large) |
| Net -Filled | System color scheme with Extra Large Font |

# Source: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
Feature: Test Asian Typography page is inherit high contrast schema

Background:
Given the user is in Control Panel Accessibility Options
When the user checks Use High Contrast on the Display tab
And the user selects high contrast scheme High Contrast White
And the user clicks OK and Apply buttons

Scenario Outline: Verify Asian Typography page inherits high contrast schema
Given a new spreadsheet document is created with data
When a chart is created and a title is inserted
And the user enters chart edit mode
And the user opens the Asian Typography page via format title context menu
Then the Asian Typography page should inherit the high contrast scheme <scheme>

Examples:
| scheme |
| High Contrast White |
| High Contrast Black(Extra Large) |

