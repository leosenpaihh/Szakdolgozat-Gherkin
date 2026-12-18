# Csoport: 42
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html

Feature: OOXML and Data Validity Test Cases

  Scenario: AOOTest-1882 Animation Emphasis Basic Spin CounterClockwise Direction Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0100.pptx is opened in MS PowerPoint 2007
    When the animation effect is played by pressing F5
    Then the animation effect is observed
    Given the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-386 Data Validity Criteria Text length greater than or equal
    Given a new spreadsheet is created and a cell range is selected
    When the menu Data - Validity is clicked and the Criteria tab is selected
    And Text length is selected from Allow
    And the Error Alert tab is selected and Show error message when invalid values are entered is checked
    And error messages are entered in Error message and OK is clicked
    Then the Validity dialog is closed
    When 15 letters are input in the range and Enter is pressed
    Then no message dialog appears
    When 10 letters are input in the range and Enter is pressed
    Then no message dialog appears
    When 9 letters are input in the range and Enter is pressed
    Then a stop message dialog appears
    When Enter is pressed
    Then the text input is not accepted
    When a blank is input in the range and Enter is pressed
    Then a stop message dialog appears
    When Enter is pressed
    Then the blank input is not accepted
