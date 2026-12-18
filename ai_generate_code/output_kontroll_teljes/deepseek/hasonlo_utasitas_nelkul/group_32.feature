# Csoport: 32
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html

Feature: Chart High Contrast Schema Inheritance

  Background:
    Given the High Contrast option is enabled in Control Panel Accessibility Options
    And the high contrast scheme "High Contrast White" is selected and applied

  Scenario: AOOTest-721 Bubble chart high contrast schema is inherited
    Given a new spreadsheet document is created with some data
    When the input data is selected and Create chart is clicked
    And bubble is selected on the chart type page
    Then the Bubble chart icon inherits the high contrast scheme "High Contrast White"
    When OK is clicked
    Then the Bubble chart is created and inherits the high contrast scheme "High Contrast White"
    When steps 2-3 are repeated with the high contrast scheme "High Contrast Black(Extra Large)"
    Then the high contrast scheme "High Contrast Black(Extra Large)" is inherited
    When steps 2-3 are repeated with the system color scheme with Extra Large Font size
    Then the system color scheme with Extra Large Font size is inherited

  Scenario: AOOTest-293 Context menu chart high contrast schema is inherited
    Given a new spreadsheet document is created with some data
    When a chart is created using the data
    Then the Bubble chart icon inherits the high contrast scheme "High Contrast White"
    When the chart is double-clicked to enter edit mode
    And a chart element is randomly selected and right-clicked
    Then the context menu inherits the high contrast scheme "High Contrast White"
    And the sensitive toolbar inherits the current high contrast scheme
    When steps 3-5 are repeated with the high contrast scheme "High Contrast Black(Extra Large)"
    Then the high contrast scheme "High Contrast Black(Extra Large)" is inherited
    When steps 3-5 are repeated with the system color scheme with Extra Large Font size
    Then the system color scheme with Extra Large Font size is inherited

  Scenario: AOOTest-299 Net chart high contrast schema is inherited
    Given a new spreadsheet document is created with some data
    When the input data is selected and Create chart is clicked
    And Net - Filled is selected on the chart type page
    Then the Net chart icon inherits the high contrast scheme "High Contrast White"
    When OK is clicked
    Then the Net Filled chart is created and inherits the high contrast scheme "High Contrast White"
    When steps 2-3 are repeated with the high contrast scheme "High Contrast Black(Extra Large)"
    Then the high contrast scheme "High Contrast Black(Extra Large)" is inherited
    When steps 2-3 are repeated with the system color scheme with Extra Large Font size
    Then the system color scheme with Extra Large Font size is inherited

  Scenario: AOOTest-310 Asian Typography page high contrast schema is inherited
    Given a new spreadsheet document is created with some data
    When a chart is created using the data and a title is inserted
    Then the Bubble chart icon inherits the high contrast scheme "High Contrast White"
    When the chart is double-clicked to enter edit mode
    And the title is selected and Format Title is selected from the context menu
    And the Asian Typography page is opened
    Then the Asian Typography page inherits the high contrast scheme "High Contrast White"
    When steps 3-4 are repeated with the high contrast scheme "High Contrast Black(Extra Large)"
    Then the high contrast scheme "High Contrast Black(Extra Large)" is inherited
