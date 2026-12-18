# Csoport: 92
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-2003_Animation-Extrance-Fly_In_From_Bottom-Left_Effect.html
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html

Feature: Spreadsheet Regular Expression Support
  Scenario: Verify spreadsheet LOOKUP function handles meta characters correctly
    Given AOO is launched
    And a sample ods file is opened
    When I check formulas containing meta characters '*', '?', '^', '$', '+', '.', '\', '(', '{', '|', ')'
    Then the formulas should work correctly as expected
    And saving the sample file as an Excel file is not supported

Feature: OOXML Animation Support
  Background:
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Fly0050.pptx
  Scenario: Check Fly In From Bottom-Left Entrance Animation Effect
    Given I verify the animation effect in MS PowerPoint 2007
    When I open the document in AOO
    And I play the animation via the main menu
    Then it should display the same effect as in MS PowerPoint

Feature: Bubble Chart High Contrast Inheritance
  Scenario Outline: Verify bubble chart inherits high contrast system settings
    Given the system high contrast scheme is set to <scheme>
    When I create a new spreadsheet document with data
    And I create a bubble chart from the data
    Then the bubble chart icon should inherit the <scheme>
    And the created bubble chart should inherit the <scheme>

    Examples:
      | scheme |
      | High Contrast White |
      | High Contrast Black(Extra Large) |
      | System color scheme with Extra Large Font size |
