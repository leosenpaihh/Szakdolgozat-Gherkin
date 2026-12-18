# Csoport: 92
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-2003_Animation-Extrance-Fly_In_From_Bottom-Left_Effect.html
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html

Feature: Spreadsheet Regular Expression LOOKUP Meta Characters

  Scenario: Formulas with wildcard meta characters work correctly
    Given the AOO application is launched
    When the user opens the ods sample file
    And checks the actual results
    Then formulas with wildcard characters '*', '?', '^', '$', '+', '.', '\', '(', '{', '|', ')', '}' work correctly as expected
    When the user saves the sample file as an Excel file
    Then saving as Excel file is not supported

Feature: OOXML Animation Fly In From Bottom-Left Effect

  Scenario: Fly In From Bottom-Left entrance animation effect is supported
    Given the sample document FFCMS2007FFCSD_Animation_Fly0050.pptx is available
    When the user opens the sample document in AOO
    Then it can be opened successfully
    When the user plays the animation by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Chart Bubble High Contrast Schema Inheritance

  Background:
    Given the system high contrast scheme is set to 'High Contrast White'

  Scenario: Bubble chart inherits high contrast schema
    When the user creates a new sc document and creates some data
    And selects the input data and clicks Create chart
    And selects bubble on the chart type page
    Then the Bubble chart icon inherits the high contrast scheme 'High Contrast White'
    When the user clicks Ok
    Then the Bubble chart is created and inherits the high contrast scheme 'High Contrast White'

  Scenario Outline: Bubble chart inherits various high contrast schemes
    Given the system high contrast scheme is set to <scheme>
    When the user creates a new sc document and creates some data
    And selects the input data and clicks Create chart
    And selects bubble on the chart type page
    Then the Bubble chart icon inherits the high contrast scheme <scheme>
    When the user clicks Ok
    Then the Bubble chart is created and inherits the high contrast scheme <scheme>

    Examples:
      | scheme                                |
      | 'High Contrast White'                 |
      | 'High Contrast Black(Extra Large)'    |
      | system color scheme with Extra Large Font size |
