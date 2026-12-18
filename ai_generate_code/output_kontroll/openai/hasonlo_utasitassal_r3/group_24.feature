# Csoport: 24
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: Data Validity Criteria Tests

  Background: 
    Given a new sheet is opened and a cell range is selected
    And the 'Data -) Validity' menu is clicked
    And the Criteria tab is selected

  Scenario Outline: Validate input based on specified criteria
    When <input_value> is entered in the range
    And "Press 'Enter'" is triggered
    Then <expected_result>

    Examples:
      | input_value            | expected_result                                          |
      | '15 letters'          | 'No message dialog'                                     |
      | '10 letters'          | 'No message dialog'                                     |
      | '9 letters'           | 'A stop message dialog appears'                         |
      | 'blank'               | 'A stop message dialog appears'                         |
      | '27:00'               | 'No message dialog'                                     |
      | '21:00'               | 'No message dialog'                                     |
      | '03:00:01'            | 'A stop message dialog appears'                         |
      | '20:59:59'            | 'A stop message dialog appears'                         |
      | 'letters'             | 'A stop message dialog appears'                         |
      | '02/01/08'            | 'No message dialog'                                     |
      | '01/02/08'            | 'No message dialog'                                     |
      | '01/01/08'            | 'A stop message dialog appears'                         |
      | '12/31/07'            | 'A stop message dialog appears'                         |
      | '12/31/07'            | 'No message dialog'                                     |
      | 'non-numeric'         | 'A stop message dialog appears'                         |
      | '99'                  | 'No message dialog'                                     |
      | '100'                 | 'No message dialog'                                     |
      | '101'                 | 'A stop message dialog appears'                         |
      | '45.5'                | 'A stop message dialog appears'                         |
      | '1.126'               | 'A stop message dialog appears'                         |
      | '0.874'               | 'A stop message dialog appears'                         |

  Scenario Outline: Validate input for dates
    When <date_input> is entered in the range
    And "Press 'Enter'" is triggered
    Then <expected_message>

    Examples:
      | date_input          | expected_message                                      |
      | '12/31/07'         | 'No message dialog'                                   |
      | '03/02/08'         | 'No message dialog'                                   |
      | '01/01/08'         | 'A stop message dialog appears'                       |
      | '03/01/08'         | 'A stop message dialog appears'                       |
      | '01/02/08'         | 'A stop message dialog appears'                       |
      | '02/29/08'         | 'A stop message dialog appears'                       |
      | 'letters'          | 'A stop message dialog appears'                       |
      | '39448'            | 'A stop message dialog appears'                       |
      | '39508'            | 'A stop message dialog appears'                       |
