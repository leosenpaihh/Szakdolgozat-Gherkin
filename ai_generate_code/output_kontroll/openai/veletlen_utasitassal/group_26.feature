# Csoport: 26
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1818_Animation-Emphasis-Basic-Wave_Effect.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
# Teszt: AOOTest-1792_TextWrapping.html

Feature: Check OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Verify animation effects in AOO and MS PowerPoint
    When I open the sample document "<document>" in MS PowerPoint 2007
    And I play it by the main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    And I play it by the main menu (or press F5)
    Then it displays the same animation effect as in MS PowerPoint

    Examples:
      | document                                          |
      | FFCMS2007FFCSD_Animation_75.pptx                 |

  Scenario Outline: Verify data validity criteria in AOO
    When I create a new spreadsheet
    And I select a cell range and click menu 'Data - Validity'
    And I select the 'Criteria' tab and select 'Time' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message' and click ok
    Then the validity dialog is closed
    When I input "<input_value>" in the range and press 'Enter'
    Then "<expected_result>"

    Examples:
      | input_value    | expected_result                                     |
      | 27:00          | No message dialog                                   |
      | 21:00          | No message dialog                                   |
      | 1.125         | No message dialog                                   |
      | 0.875         | No message dialog                                   |
      | 03:00:01      | A stop message dialog appears                       |
      |                | The time you input in step 8 is not accepted      |
      | 20:59:59      | A stop message dialog appears                       |
      |                | The time you input in step 10 is not accepted     |
      | 1.126         | A stop message dialog appears                       |
      |                | The number you input in step 12 is not accepted    |
      | 0.874         | A stop message dialog appears                       |
      |                | The number you input in step 14 is not accepted    |
      | letters        | A stop message dialog appears                       |
      |                | The letters you input in step 16 is not accepted   |
      | 24:00         | No message dialog                                   |
      | 12:00         | A stop message dialog appears                       |
      |                | The time you input in step 19 is not accepted      |

  Scenario Outline: Verify text wrapping support in AOO and MS Excel
    When I open the sample document "<document>" in MS Excel 2007
    And I check the cell's text wrapping in steps 1 and 2
    Then it displays the same text wrapping in AOO Calc as in MS Excel

    Examples:
      | document                                           |
      | MS2007FFCSC_CellStyle_TextWrapping.xlsx           |
