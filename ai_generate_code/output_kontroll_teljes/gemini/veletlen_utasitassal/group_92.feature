# Csoport: 92
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-2003_Animation-Extrance-Fly_In_From_Bottom-Left_Effect.html
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html

Feature: OpenOffice feature verification

  Scenario: Verify spreadsheet regular expression lookup with meta characters
    Given AOO application is launched
    And a spreadsheet sample file is opened
    When I perform LOOKUP with meta characters "*", "?", "^", "$", "+", ".", "\", "(", "(", "{", "|", ")", ")", "}"
    Then formulas with these wildcards should work correctly
    But saving the sample file as an Excel file is not supported

  Scenario: Verify Fly In From Bottom-Left Entrance Animation in OOXML
    Given a PPTX file with Fly In From Bottom-Left entrance animation is prepared
    When I open the document in AOO
    Then it should open successfully
    And playing the animation should display the same effect as in MS PowerPoint

  Scenario Outline: Verify bubble chart inherits high contrast schema
    Given the system high contrast scheme is set to <scheme>
    When I create a new spreadsheet document with data
    And I create a bubble chart from the data
    Then the bubble chart icon should inherit the <scheme>
    And the created bubble chart should inherit the <scheme>

    Examples:
      | scheme |
      | High Contrast White |
      | High Contrast Black(Extra Large) |
      | System color scheme with Extra Large Font |
