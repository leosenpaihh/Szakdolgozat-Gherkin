# Csoport: 42
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html

Feature: OpenOffice Test Suite

  Scenario: Verify Spin CounterClockwise Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0100.pptx is retrieved from the SVN repository
    When the document is opened in AOO Impress
    Then the animation effect should be displayed consistently with MS PowerPoint 2007

  Scenario Outline: Verify Data Validity Text Length criteria
    Given a new spreadsheet is created
    And a cell range is selected
    When the user navigates to Data - Validity and selects Criteria tab
    And selects Text length from Allow
    And sets the criteria to greater than or equal to 10
    And enables Show error message when invalid values are entered in the Error Alert tab
    And inputs <input_value> in the range and presses Enter
    Then the result should be <expected_result>

    Examples:
      | input_value | expected_result          |
      | 15 letters  | No message dialog        |
      | 10 letters  | No message dialog        |
      | 9 letters   | A stop message dialog    |
      | " "         | A stop message dialog    |
