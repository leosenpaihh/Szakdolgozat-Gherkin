# Csoport: 32
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html

Feature: High contrast schema inheritance in charts

  Background:
    Given the user goes to Control Panel -> Accessibility Options
    And on the Display tab, checks the option 'Use High Contrast'
    And clicks the 'Settings' button and selects the high contrast scheme 'High Contrast White'
    And clicks the OK button and then the Apply button

  Scenario: Bubble chart icon and chart inherit high contrast schema
    Given a new spreadsheet document is created with some data
    When the user selects the input data and clicks Create chart
    And on the chart type page selects bubble
    Then the Bubble chart icon inherits the high contrast scheme 'High Contrast White'
    When the user clicks OK
    Then the Bubble chart is created and inherits the high contrast scheme 'High Contrast White'

  Scenario: Bubble chart inherits high contrast scheme High Contrast Black (Extra Large)
    Given a new spreadsheet document is created with some data
    When the user selects the input data and clicks Create chart
    And on the chart type page selects bubble
    Then the Bubble chart icon inherits the high contrast scheme 'High Contrast Black(Extra Large)'
    When the user clicks OK
    Then the Bubble chart is created and inherits the high contrast scheme 'High Contrast Black(Extra Large)'

  Scenario: Bubble chart inherits system color scheme with Extra Large Font size
    Given a new spreadsheet document is created with some data
    When the user selects the input data and clicks Create chart
    And on the chart type page selects bubble
    Then the Bubble chart icon inherits the system color scheme with Extra Large Font size
    When the user clicks OK
    Then the Bubble chart is created and inherits the system color scheme with Extra Large Font size

  Scenario: Context menu chart inherits high contrast schema
    Given a new spreadsheet document is created with some data
    When the user creates a chart using the data
    Then the chart inherits the high contrast scheme 'High Contrast White'
    When the user double clicks the chart to enter edit mode
    And randomly selects a chart element and right clicks the mouse
    Then the context menu inherits the high contrast scheme 'High Contrast White'
    And the sensitive toolbar inherits the current high contrast scheme

  Scenario: Context menu chart inherits high contrast scheme High Contrast Black (Extra Large)
    Given a new spreadsheet document is created with some data
    When the user creates a chart using the data
    And double clicks the chart to enter edit mode
    And randomly selects a chart element and right clicks the mouse
    Then the context menu inherits the high contrast scheme 'High Contrast Black(Extra Large)'
    And the sensitive toolbar inherits the current high contrast scheme

  Scenario: Context menu chart inherits system color scheme with Extra Large Font size
    Given a new spreadsheet document is created with some data
    When the user creates a chart using the data
    And double clicks the chart to enter edit mode
    And randomly selects a chart element and right clicks the mouse
    Then the context menu inherits the system color scheme with Extra Large Font size
    And the sensitive toolbar inherits the current high contrast scheme

  Scenario: Net Filled chart icon and chart inherit high contrast schema
    Given a new spreadsheet document is created with some data
    When the user selects the input data and clicks Create chart
    And on the chart type page selects Net -Filled
    Then the Net chart icon inherits the high contrast scheme 'High Contrast White'
    When the user clicks OK
    Then the Net Filled chart is created and inherits the high contrast scheme 'High Contrast White'

  Scenario: Net Filled chart inherits high contrast scheme High Contrast Black (Extra Large)
    Given a new spreadsheet document is created with some data
    When the user selects the input data and clicks Create chart
    And on the chart type page selects Net -Filled
    Then the Net chart icon inherits the high contrast scheme 'High Contrast Black(Extra Large)'
    When the user clicks OK
    Then the Net Filled chart is created and inherits the high contrast scheme 'High Contrast Black(Extra Large)'

  Scenario: Net Filled chart inherits system color scheme with Extra Large Font size
    Given a new spreadsheet document is created with some data
    When the user selects the input data and clicks Create chart
    And on the chart type page selects Net -Filled
    Then the Net chart icon inherits the system color scheme with Extra Large Font size
    When the user clicks OK
    Then the Net Filled chart is created and inherits the system color scheme with Extra Large Font size

  Scenario: Asian Typography page inherits high contrast schema
    Given a new spreadsheet document is created with some data
    When the user creates a chart using the data and inserts a title
    Then the chart inherits the high contrast scheme 'High Contrast White'
    When the user double clicks the chart to enter edit mode
    And selects the title and from the context menu selects format title and goes to the Asian Typography page
    Then the Asian Typography page inherits the high contrast scheme 'High Contrast White'

  Scenario: Asian Typography page inherits high contrast scheme High Contrast Black (Extra Large)
    Given a new spreadsheet document is created with some data
    When the user creates a chart using the data and inserts a title
    And double clicks the chart to enter edit mode
    And selects the title and from the context menu selects format title and goes to the Asian Typography page
    Then the Asian Typography page inherits the high contrast scheme 'High Contrast Black(Extra Large)'
