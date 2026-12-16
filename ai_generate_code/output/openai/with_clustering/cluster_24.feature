# Cluster: 24
# AI: OPENAI
# Tesztesetek száma: 6

Feature: Data Validity Criteria Tests

  Background:
    Given New a sc , select a cell range and click menu 'Data -) Validity', select Criteria tab
    And select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok
    And Validity dialog is closed.

  Scenario Outline: Validate various data criteria
    When Input <input_value> in the range, press 'Enter'
    Then <expected_result>

    Examples:
      | input_value            | expected_result                                      |
      | '15 letters'          | 'No message dialog'                                  |
      | '10 letters'          | 'No message dialog'                                  |
      | '9 letters'           | 'A stop message dialog appears'                      |
      | ' ' (a blank)         | 'A stop message dialog appears'                      |
      | '27:00'               | 'No message dialog'                                  |
      | '21:00'               | 'No message dialog'                                  |
      | '1.125'               | 'No message dialog'                                  |
      | '0.875'               | 'No message dialog'                                  |
      | '03:00:01'            | 'A stop message dialog appears'                      |
      | '20:59:59'            | 'A stop message dialog appears'                      |
      | '1.126'               | 'A stop message dialog appears'                      |
      | '0.874'               | 'A stop message dialog appears'                      |
      | 'letters'             | 'A stop message dialog appears'                      |
      | '02/01/08'            | 'No message dialog'                                  |
      | '01/02/08'            | 'No message dialog'                                  |
      | '01/01/08'            | 'A stop message dialog appears'                      |
      | '12/31/07'            | 'A stop message dialog appears'                      |
      | '12/31/07'            | 'No message dialog'                                  |
      | '03/02/08'            | 'No message dialog'                                  |
      | '01/01/08'            | 'A stop message dialog appears'                      |
      | '03/01/08'            | 'A stop message dialog appears'                      |
      | '01/02/08'            | 'A stop message dialog appears'                      |
      | '02/29/08'            | 'A stop message dialog appears'                      |
      | 'letters'             | 'A stop message dialog appears'                      |
      | '39448'               | 'A stop message dialog appears'                      |
      | '39450'               | 'A stop message dialog appears'                      |
      | '39909'               | 'A stop message dialog appears'                      |
      | '99'                  | 'No message dialog'                                  |
      | '100'                 | 'No message dialog'                                  |
      | '101'                 | 'A stop message dialog appears'                      |
      | '45.5'                | 'A stop message dialog appears'                      |
      | 'letters'             | 'A stop message dialog appears'                      |