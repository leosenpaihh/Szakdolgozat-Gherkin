# Csoport: 42
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html

Feature: Animation Effect Support in AOO

  Background:
    Given I have an apache.org account

  Scenario Outline: Check support for Spin CounterClockwise Direction Basic Emphasis Animation Effect
    When I open the sample document "<document>" in MS PowerPoint 2007
    And I play it by the main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it should open successfully
    When I play it by the main menu or press F5
    Then it should display the same animation effect as in MS PowerPoint

    Examples:
      | document                                           |
      | FFCMS2007FFCSD_Animation_Spin0100.pptx          |

Feature: Data Validity Criteria - Text Length

  Scenario Outline: Validate text length entries
    When I create a new spreadsheet
    And I select a cell range and click menu 'Data - Validity'
    And I select the Criteria tab
    And I select 'Text length' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered'
    And I input some messages in 'Error message' and click OK
    Then the validity dialog should be closed
    When I input "<input_length>" letters in the range and press 'Enter'
    Then "<expected_result>" should occur

    Examples:
      | input_length | expected_result                                           |
      | 15           | No message dialog                                         |
      | 10           | No message dialog                                         |
      | 9            | A stop message dialog appears                             |
      | 10           | The text you input is not accepted                       |
      | 0            | A stop message dialog appears                             |
      | 0            | The text you input is not accepted                       |
