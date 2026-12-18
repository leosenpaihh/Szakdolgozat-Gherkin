# Csoport: 24
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: Data Validity Criteria

  Background: 
    Given a new spreadsheet 
    And I select a cell range 
    And I click menu 'Data -) Validity'
    And I select Criteria tab 
    And I select 'Error Alert' tab 
    And I check 'Show error message when invalid values are entered'
    And I input some messages in 'Error message' 
    And I click ok

  Scenario Outline: Validate input under different criteria
    When I select '<allow>' from 'Allow'
    And I input '<input_value>' in the range
    And I press 'Enter'
    Then '<expected_result>'

    Examples: 
      | allow        | input_value        | expected_result                                              |
      | Text length  | 15 letters         | No message dialog                                           |
      | Text length  | 10 letters         | No message dialog                                           |
      | Text length  | 9 letters          | A stop message dialog appears                               |
      | Text length  | blank              | A stop message dialog appears                               |
      | Time         | '27:00'            | No message dialog                                           |
      | Time         | '21:00'            | No message dialog                                           |
      | Time         | '03:00:01'        | A stop message dialog appears                               |
      | Time         | '20:59:59'        | A stop message dialog appears                               |
      | Time         | '12:00'           | A stop message dialog appears                               |
      | Date         | '02/01/08'        | No message dialog                                           |
      | Date         | '01/01/08'        | A stop message dialog appears                               |
      | Date         | '12/31/07'        | No message dialog                                           |
      | Date         | '01/02/08'        | A stop message dialog appears                               |
      | Date         | '03/01/08'        | A stop message dialog appears                               |
      | Decimal      | 0.33333333        | No message dialog                                           |
      | Decimal      | 0.3               | A stop message dialog appears                               |
      | Decimal      | 0.333333333       | A stop message dialog appears                               |
      | Whole Numbers | 99                | No message dialog                                           |
      | Whole Numbers | 100               | No message dialog                                           |
      | Whole Numbers | 101               | A stop message dialog appears                               |
      | Whole Numbers | 45.5              | A stop message dialog appears                               |
      | Date         | '01/01/08'        | A stop message dialog appears                               |
      | Date         | '03/02/08'        | No message dialog                                           |
      | Date         | '02/29/08'        | A stop message dialog appears                               |

  Scenario: Invalid characters in the range
    When I select 'Text length' from 'Allow'
    And I input 'letters' in the range
    And I press 'Enter'
    Then 'The letters you input in step 10 is not accepted'

  Scenario: Input a number outside valid range
    When I select 'Date' from 'Allow'
    And I input a number between 39448 and 39508 (included) in the range
    And I press 'Enter'
    Then 'The number you input in step 16 is not accepted'
