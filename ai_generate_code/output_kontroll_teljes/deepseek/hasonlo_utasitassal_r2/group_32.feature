# Csoport: 32
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html

Feature: High contrast schema inheritance for charts

  Background:
    Given the system high contrast scheme is set to "High Contrast White"

  Scenario: Bubble chart type icon inherits high contrast schema
    Given a new sc document with data
    When the input data is selected and Create chart is clicked
    And bubble chart type is selected on the chart type page
    Then the bubble chart icon inherits the high contrast scheme "High Contrast White"
    When OK is clicked
    Then the bubble chart is created and inherits the high contrast scheme "High Contrast White"

  Scenario Outline: Bubble chart inherits various high contrast schemes
    Given the system high contrast scheme is set to "<scheme>"
    And a new sc document with data
    When the input data is selected and Create chart is clicked
    And bubble chart type is selected on the chart type page
    Then the bubble chart icon inherits the high contrast scheme "<scheme>"
    When OK is clicked
    Then the bubble chart is created and inherits the high contrast scheme "<scheme>"

    Examples:
      | scheme                                  |
      | High Contrast White                     |
      | High Contrast Black (Extra Large)       |
      | System color scheme with Extra Large Font |

  Scenario Outline: Context menu chart inherits high contrast schema
    Given the system high contrast scheme is set to "<scheme>"
    And a new sc document with data
    When a chart is created using the data
    And the chart is double-clicked to enter edit mode
    And a chart element is randomly selected and right-clicked
    Then the context menu inherits the high contrast scheme "<scheme>"
    And the sensitive toolbar inherits the current high contrast scheme

    Examples:
      | scheme                                  |
      | High Contrast White                     |
      | High Contrast Black (Extra Large)       |
      | System color scheme with Extra Large Font |

  Scenario Outline: Net Filled chart inherits high contrast schema
    Given the system high contrast scheme is set to "<scheme>"
    And a new sc document with data
    When the input data is selected and Create chart is clicked
    And Net - Filled chart type is selected on the chart type page
    Then the Net chart icon inherits the high contrast scheme "<scheme>"
    When OK is clicked
    Then the Net Filled chart is created and inherits the high contrast scheme "<scheme>"

    Examples:
      | scheme                                  |
      | High Contrast White                     |
      | High Contrast Black (Extra Large)       |
      | System color scheme with Extra Large Font |

  Scenario Outline: Asian Typography page inherits high contrast schema
    Given the system high contrast scheme is set to "<scheme>"
    And a new sc document with data
    When a chart is created using the data and a title is inserted
    And the chart is double-clicked to enter edit mode
    And the title is selected and Format Title is chosen from the context menu
    And the Asian Typography page is opened
    Then the Asian Typography page inherits the high contrast scheme "<scheme>"

    Examples:
      | scheme                                  |
      | High Contrast White                     |
      | High Contrast Black (Extra Large)       |
