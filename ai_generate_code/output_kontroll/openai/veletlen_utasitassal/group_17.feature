# Csoport: 17
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html

Feature: Data Validity and TOC Settings Verification

  Background:
    Given a sample file for validation

  Scenario Outline: Verify text length validity messages
    When <action>
    Then <expected_result>

    Examples:
      | action                                                    | expected_result                                                     |
      | New a SC, select a cell range and click menu 'Data -) Validity', select Criteria tab  |                                                                |
      | select 'Text length' from 'Allow'                        |                                                                |
      | select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok | Validity dialog is closed.                                    |
      | Input 15 letters in the range, press 'Enter'            | No message dialog                                               |
      | Input 10 letters in the range, press 'Enter'            | No message dialog                                               |
      | Input 9 letters in the range, press 'Enter'             | A stop message dialog appears                                   |
      | Press 'Enter'                                           | The text you input in step 6 is not accepted                  |
      | Input ' '(a blank) in the range, press 'Enter'          | A stop message dialog appears                                   |
      | Press 'Enter'                                           | The text you input in step 8 is not accepted                  |

  Scenario: Verify TOC settings and styles
    Given I verify Built-in TOC styles against MS Word 2003
    When I check the TOC in the first page
    Then the TOC in AOO is the same as that in MS Word 2003
    And the jump function works well
    When I update the TOC
    Then the TOC after update is the same as before update
