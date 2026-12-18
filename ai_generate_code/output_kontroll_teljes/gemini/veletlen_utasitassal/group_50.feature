# Csoport: 50
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html

Feature: Data Validity and Formatting Features

  Scenario: Data Validity Criteria for Decimal
    Given a new spreadsheet
    And a cell range is selected
    And 'Data' then 'Validity' is selected
    And the 'Criteria' tab is selected
    And 'Decimal' is selected from 'Allow'
    And the 'Error Alert' tab is selected
    And 'Show error message when invalid values are entered' is checked
    And an error message is input
    When the user clicks 'OK'
    And the cell range is set to the following values:
      | input_value | expected_result |
      | 0.33333333 | No message dialog |
      | =1/3 | No message dialog |
      | 0.3 | A stop message dialog appears |
      | 0.333333333 | A stop message dialog appears |
      | abc | A stop message dialog appears |
    Then the input should be handled according to the expected result

  Scenario: List Style Level 7 Paragraph Styling
    Given a new writer document
    And 'Styles and Formatting' dialog is enabled
    And 'List style' is selected
    And 'List 4' style is selected
    When the numbering style is modified in 'Numbering'
    And the 'List 4' style is applied to selected paragraphs
    And the paragraphs are promoted to level 7
    Then the numbering style should be applied successfully
    And the document maintains the same effect after saving and reopening as an ODT file

  Scenario: OOXML PowerPoint Animation Effect Compatibility
    Given a sample document FFCMS2007FFCSD_Animation_35.pptx is opened in AOO Impress
    When the animation is played
    Then the display should match the MS PowerPoint 2007 presentation effect
