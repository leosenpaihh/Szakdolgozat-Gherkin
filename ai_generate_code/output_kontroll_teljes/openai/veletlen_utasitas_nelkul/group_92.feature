# Csoport: 92
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-2003_Animation-Extrance-Fly_In_From_Bottom-Left_Effect.html
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html

Feature: Validate Spreadsheet Regular Expression and Animation Effects

  Background:
    Given the user has the necessary permissions and access to required files

  Scenario: Validate Meta characters for Spreadsheet regular expression in LOOKUP
    Given the sample file is opened in AOO
    When AOO application is launched
    Then it should launch successfully
    When the ods sample file is opened with AOO
    Then the sample file should be loaded successfully
    When the actual results are checked
    Then formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' should work correctly as expected
    When the sample file is saved as an Excel file
    Then it should not support saving as Excel

  Scenario: Validate Fly In From Bottom-Left Effect in AOO
    Given the sample document FFCMS2007FFCSD_Animation_Fly0050.pptx is opened in MS PowerPoint 2007
    When the animation is played by the main menu
    Then the animation effect should display correctly
    When it is opened in AOO
    Then it can be opened successfully
    When it is played by the main menu
    Then it should display the same between MS PowerPoint and AOO Impress

  Scenario: Validate Bubble chart inherits high contrast schema
    Given the high contrast option is enabled in Accessibility Options
    When a new document is created and data is entered
    Then the input data should be ready for chart creation
    When the input data is selected and bubble chart is created
    Then the bubble chart icon should inherit high contrast scheme 'High Contrast White'
    When the process is repeated for high contrast scheme 'High Contrast Black(Extra Large)'
    Then it should confirm the inheritance of the high contrast scheme
    When the process is repeated with Extra Large Font size
    Then it should confirm the system color scheme can be inherited
