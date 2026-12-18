# Csoport: 42
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html

Feature: Animation Emphasis Basic Spin CounterClockwise Direction Effect

  Scenario: AOOTest-1882 Check OOXML MS PowerPoint support with feature Spin CounterClockwise Direction Basic Emphasis Animation Effect in AOO
    Given apache.org account is available to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Spin0100.pptx from svn in MS PowerPoint 2007
    And Play it by main menu or press F5 and see animation effect
    Then It can be opened successfully in AOO
    And It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-386 Data Validity Criteria Text length greater than or equal
    Given New a SC and select a cell range and click menu Data Validity and select Criteria tab
    When select Text length from Allow
    And select Error Alert tab and check Show error message when invalid values are entered
    And input some messages in Error message and click ok
    Then Validity dialog is closed
    When Input 15 letters in the range and press Enter
    Then No message dialog
    When Input 10 letters in the range and press Enter
    Then No message dialog
    When Input 9 letters in the range and press Enter
    Then A stop message dialog appears
    When Press Enter
    Then The text you input in step 6 is not accepted
    When Input a blank in the range and press Enter
    Then A stop message dialog appears
    When Press Enter
    Then The text you input in step 8 is not accepted
