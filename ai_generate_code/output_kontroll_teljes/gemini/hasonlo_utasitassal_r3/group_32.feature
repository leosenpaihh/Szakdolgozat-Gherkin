# Csoport: 32
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html

Feature: High Contrast Schema Inheritance in Charts

  Background:
    Given the user has navigated to Control Panel Accessibility Options
    And the user has enabled Use High Contrast
    And the user has set the high contrast scheme to the specified scheme
    And the user has clicked OK and Apply

  Scenario Outline: Verify chart components inherit high contrast schema
    Given a new document is created with data
    And a "<chart_type>" chart is created using the data
    When the chart is created
    Then the "<chart_type>" chart icon and elements should inherit the "<scheme>"
    And the "<chart_type>" chart should display correctly under the "<scheme>"

    Examples:
      | chart_type | scheme                        |
      | Bubble     | High Contrast White           |
      | Bubble     | High Contrast Black(Extra Large) |
      | Bubble     | Extra Large Font size scheme  |
      | Net-Filled | High Contrast White           |
      | Net-Filled | High Contrast Black(Extra Large) |
      | Net-Filled | Extra Large Font size scheme  |

  Scenario Outline: Verify context menu and UI elements inherit high contrast schema
    Given a new document is created with data
    And a chart is created using the data
    And the user enters edit mode by double clicking the chart
    When the user performs a context action on "<element>"
    Then the "<element>" should inherit the "<scheme>"

    Examples:
      | element         | scheme                        |
      | Chart element   | High Contrast White           |
      | Chart element   | High Contrast Black(Extra Large) |
      | Chart element   | Extra Large Font size scheme  |
      | Sensitive toolbar| High Contrast White           |
      | Sensitive toolbar| High Contrast Black(Extra Large) |
      | Sensitive toolbar| Extra Large Font size scheme  |

  Scenario Outline: Verify Asian Typography page inherits high contrast schema
    Given a new document is created with data
    And a chart is created with a title
    And the user enters edit mode
    When the user selects the title and navigates to the Asian Typography page
    Then the Asian Typography page should inherit the "<scheme>"

    Examples:
      | scheme                           |
      | High Contrast White              |
      | High Contrast Black(Extra Large) |
