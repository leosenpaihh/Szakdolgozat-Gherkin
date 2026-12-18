# Csoport: 24
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: Data Validity Criteria

  Background:
    Given a new spreadsheet is created
    And a cell range is selected
    And the Data - Validity menu is opened
    And the Criteria tab is selected

  Scenario Outline: Validate text length greater than or equal
    Given Text length is selected from Allow
    And Error Alert tab is selected with Show error message when invalid values are entered checked and an error message entered
    When the Validity dialog is confirmed
    Then the Validity dialog is closed
    When "<input>" is entered in the range and Enter is pressed
    Then "<result>" is displayed

    Examples:
      | input          | result                                      |
      | 15 letters     | No message dialog                           |
      | 10 letters     | No message dialog                           |
      | 9 letters      | A stop message dialog appears               |
      | ' ' (a blank)  | A stop message dialog appears               |

  Scenario Outline: Validate Time criteria
    Given Time is selected from Allow
    And Error Alert tab is selected with Show error message when invalid values are entered checked and an error message entered
    When the Validity dialog is confirmed
    Then the Validity dialog is closed
    When "<input>" is entered in the range and Enter is pressed
    Then "<result>" is displayed

    Examples:
      | input       | result                          |
      | '27:00'     | No message dialog               |
      | '21:00'     | No message dialog               |
      | 1.125       | No message dialog               |
      | 0.875       | No message dialog               |
      | '03:00:01'  | A stop message dialog appears   |
      | '20:59:59'  | A stop message dialog appears   |
      | 1.126       | A stop message dialog appears   |
      | 0.874       | A stop message dialog appears   |
      | letters     | A stop message dialog appears   |
      | 24:00       | No message dialog               |
      | 12:00       | A stop message dialog appears   |

  Scenario Outline: Validate Date greater than
    Given Date is selected from Allow
    And Error Alert tab is selected with Show error message when invalid values are entered checked and an error message entered
    When the Validity dialog is confirmed
    Then the Validity dialog is closed
    When "<input>" is entered in the range and Enter is pressed
    Then "<result>" is displayed

    Examples:
      | input       | result                          |
      | '02/01/08'  | No message dialog               |
      | '01/02/08'  | No message dialog               |
      | '01/01/08'  | A stop message dialog appears   |
      | '12/31/07'  | A stop message dialog appears   |

  Scenario Outline: Validate Decimal equal
    Given Decimal is selected from Allow
    And Error Alert tab is selected with Show error message when invalid values are entered checked and an error message entered
    When the Validity dialog is confirmed
    Then the Validity dialog is closed
    When "<input>" is entered in the range and Enter is pressed
    Then "<result>" is displayed

    Examples:
      | input          | result                          |
      | 0.33333333     | No message dialog               |
      | '=1/3'         | No message dialog               |
      | 0.3            | A stop message dialog appears   |
      | 0.333333333    | A stop message dialog appears   |
      | letters        | A stop message dialog appears   |

  Scenario Outline: Validate Date not between
    Given Date is selected from Allow
    And Error Alert tab is selected with Show error message when invalid values are entered checked and an error message entered
    When the Validity dialog is confirmed
    Then the Validity dialog is closed
    When "<input>" is entered in the range and Enter is pressed
    Then "<result>" is displayed

    Examples:
      | input                                          | result                          |
      | '12/31/07'                                     | No message dialog               |
      | '03/02/08'                                     | No message dialog               |
      | '01/01/08'                                     | A stop message dialog appears   |
      | '03/01/08'                                     | A stop message dialog appears   |
      | '01/02/08'                                     | A stop message dialog appears   |
      | '02/29/08'                                     | A stop message dialog appears   |
      | some letters                                   | A stop message dialog appears   |
      | number between 39448 and 39508 (included)      | A stop message dialog appears   |

  Scenario Outline: Validate Whole Numbers less than or equal
    Given Whole Numbers is selected from Allow
    And Error Alert tab is selected with Show error message when invalid values are entered checked and an error message entered
    When the Validity dialog is confirmed
    Then the Validity dialog is closed
    When "<input>" is entered in the range and Enter is pressed
    Then "<result>" is displayed

    Examples:
      | input    | result                          |
      | 99       | No message dialog               |
      | 100      | No message dialog               |
      | 101      | A stop message dialog appears   |
      | 45.5     | A stop message dialog appears   |
      | letters  | A stop message dialog appears   |
