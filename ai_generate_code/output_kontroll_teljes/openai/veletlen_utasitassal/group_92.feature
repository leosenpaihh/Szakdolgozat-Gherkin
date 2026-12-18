# Csoport: 92
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-2003_Animation-Extrance-Fly_In_From_Bottom-Left_Effect.html
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html

Feature: Spreadsheet Regular Expression and Animation Effects

  Background:
    Given the user has the necessary applications installed
    And the user has an Apache account to access sample documents

  Scenario Outline: Test Meta characters for Spreadsheet regular expression
    Given the user launches AOO application
    Then AOO launched successfully
    When the user opens the ods sample file with AOO
    Then the sample file should be loaded successfully
    When the user checks actual results
    Then formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When the user attempts to save the sample file as an Excel file
    Then the feature should not support saving

  Scenario: Check OOXML support with Fly In From Bottom-Left Effect
    Given the user opens the sample document FFCMS2007FFCSD_Animation_Fly0050.pptx in MS PowerPoint 2007
    When the user plays it by the main menu
    Then the animation effect is displayed
    When the user opens it in AOO
    Then it can be opened successfully
    When the user plays it by the main menu
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario Outline: Verify Bubble chart inheritance with high contrast schema
    Given the user goes to Control Panel -) Accessibility Options
    And the user checks the option 'Use High Contrast'
    And the user selects the high contrast scheme 'High Contrast White'
    When the user creates a new sc document and creates some data
    And the user selects the input data and clicks Create chart
    And on the chart type page selects bubble
    Then the Bubble chart icon inherits high contrast scheme 'High Contrast White'
    When the user clicks Ok
    Then the bubble chart is created and inherits the high contrast scheme 'High Contrast White'
    When the user repeats the steps for 'High Contrast Black(Extra Large)'
    Then it checks if the high contrast scheme is inherited
    When the user repeats the steps for system color scheme with Extra Large Font size
    Then it checks if it can be inherited
