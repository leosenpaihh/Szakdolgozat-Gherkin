# Csoport: 24
# Feltetel: hasonlo_utasitassal_r2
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
    And the Data Validity dialog is opened on the Criteria tab
    And the Error Alert tab is opened
    And Show error message when invalid values are entered is checked
    And an error message is entered
    And OK is clicked
    Then the Validity dialog is closed

  Scenario Outline: Text length greater than or equal to criteria
    Given Text length is selected from the Allow list
    When <input> is entered in the range and Enter is pressed
    Then <result>

    Examples:
      | input              | result                          |
      | 15 letters         | No message dialog               |
      | 10 letters         | No message dialog               |
      | 9 letters          | A stop message dialog appears   |
      | a blank character  | A stop message dialog appears   |

  Scenario Outline: Time criteria
    Given Time is selected from the Allow list
    When <input> is entered in the range and Enter is pressed
    Then <result>

    Examples:
      | input       | result                        |
      | 27:00       | No message dialog             |
      | 21:00       | No message dialog             |
      | 1.125       | No message dialog             |
      | 0.875       | No message dialog             |
      | 03:00:01    | A stop message dialog appears |
      | 20:59:59    | A stop message dialog appears |
      | 1.126       | A stop message dialog appears |
      | 0.874       | A stop message dialog appears |
      | letters     | A stop message dialog appears |
      | 24:00       | No message dialog             |
      | 12:00       | A stop message dialog appears |

  Scenario Outline: Date greater than criteria
    Given Date is selected from the Allow list
    When <input> is entered in the range and Enter is pressed
    Then <result>

    Examples:
      | input    | result                        |
      | 02/01/08 | No message dialog             |
      | 01/02/08 | No message dialog             |
      | 01/01/08 | A stop message dialog appears |
      | 12/31/07 | A stop message dialog appears |

  Scenario Outline: Decimal equal criteria
    Given Decimal is selected from the Allow list
    When <input> is entered in the range and Enter is pressed
    Then <result>

    Examples:
      | input       | result                        |
      | 0.33333333  | No message dialog             |
      | =1/3        | No message dialog             |
      | 0.3         | A stop message dialog appears |
      | 0.333333333 | A stop message dialog appears |
      | letters     | A stop message dialog appears |

  Scenario Outline: Date not between criteria
    Given Date is selected from the Allow list
    When <input> is entered in the range and Enter is pressed
    Then <result>

    Examples:
      | input                          | result                        |
      | 12/31/07                       | No message dialog             |
      | 03/02/08                       | No message dialog             |
      | 01/01/08                       | A stop message dialog appears |
      | 03/01/08                       | A stop message dialog appears |
      | 01/02/08                       | A stop message dialog appears |
      | 02/29/08                       | A stop message dialog appears |
      | letters                        | A stop message dialog appears |
      | number between 39448 and 39508 | A stop message dialog appears |

  Scenario Outline: Whole numbers less than or equal criteria
    Given Whole Numbers is selected from the Allow list
    When <input> is entered in the range and Enter is pressed
    Then <result>

    Examples:
      | input   | result                        |
      | 99      | No message dialog             |
      | 100     | No message dialog             |
      | 101     | A stop message dialog appears |
      | 45.5    | A stop message dialog appears |
      | letters | A stop message dialog appears |
