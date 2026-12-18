# Csoport: 92
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-2003_Animation-Extrance-Fly_In_From_Bottom-Left_Effect.html
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html

Feature: Meta character for Spreadsheet regular expression LOOKUP

  Scenario: Verify meta characters for Spreadsheet regular expression LOOKUP
    Given Launch AOO application
    Then AOO launched successfully
    When Open ods sample file with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When Save the sample file as Excel file
    Then Not support

Feature: Check OOXML support with Fly In From Bottom-Left Effect Entrance Animation in AOO

  Scenario: Verify Fly In From Bottom-Left Effect Entrance Animation Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_Fly0050.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, play it by main menu or press F5 and see animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Bubble chart inherits high contrast schema

  Background:
    Given Go to Control Panel - Accessibility Options
    And On the Display tab, check the option 'Use High Contrast'
    And Click the 'Settings' button and select the high contrast scheme 'High Contrast White'
    And Click the OK button and then the Apply button

  Scenario: Verify bubble chart inherits High Contrast White scheme
    Given New a sc document and create some data
    When Select the input data and click Create chart, on chart type page select bubble
    Then Check Bubble chart icon inherit high contrast scheme 'High Contrast White'
    When Click Ok
    Then Bubble chart is create, check bubble inherit high contrast scheme 'High Contrast White'

  Scenario: Verify bubble chart inherits High Contrast Black Extra Large scheme
    Given New a sc document and create some data
    When Select the input data and click Create chart, on chart type page select bubble
    And Click Ok
    Then Bubble chart is create, check bubble inherit high contrast scheme 'High Contrast Black(Extra Large)'

  Scenario: Verify bubble chart inherits system color scheme with Extra Large Font size
    Given New a sc document and create some data
    When Select the input data and click Create chart, on chart type page select bubble
    And Click Ok
    Then Bubble chart is create, check the system color scheme with Extra Large Font size can be inherited
