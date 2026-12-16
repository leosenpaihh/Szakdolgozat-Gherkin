# Cluster: 24
# AI: DEEPSEEK
# Tesztesetek száma: 6

Feature: Data Validity Criteria

  Background:
    Given a new spreadsheet is open
    And a cell range is selected
    And the Data Validity menu is opened
    And the Criteria tab is selected

  Scenario Outline: Text length validation with greater than or equal criteria
    When "<allow_type>" is selected from Allow
    And the Error Alert tab is opened with error message enabled
    And "<input>" is entered in the range and Enter is pressed
    Then "<result>"

    Examples:
      | allow_type  | input                                      | result                                          |
      | Text length | 15 letters                                 | No message dialog                               |
      | Text length | 10 letters                                 | No message dialog                               |
      | Text length | 9 letters                                  | A stop message dialog appears                   |
      | Text length | a blank space                              | A stop message dialog appears                   |

  Scenario Outline: Time validation
    When "Time" is selected from Allow
    And the Error Alert tab is opened with error message enabled
    And "<input>" is entered in the range and Enter is pressed
    Then "<result>"

    Examples:
      | input         | result                              |
      | 27:00         | No message dialog                   |
      | 21:00         | No message dialog                   |
      | 1.125         | No message dialog                   |
      | 0.875         | No message dialog                   |
      | 03:00:01      | A stop message dialog appears       |
      | 20:59:59      | A stop message dialog appears       |
      | 1.126         | A stop message dialog appears       |
      | 0.874         | A stop message dialog appears       |
      | letters       | A stop message dialog appears       |
      | 24:00         | No message dialog                   |
      | 12:00         | A stop message dialog appears       |

  Scenario Outline: Date validation with greater than criteria
    When "Date" is selected from Allow
    And the Error Alert tab is opened with error message enabled
    And "<input>" is entered in the range and Enter is pressed
    Then "<result>"

    Examples:
      | input     | result                        |
      | 02/01/08  | No message dialog             |
      | 01/02/08  | No message dialog             |
      | 01/01/08  | A stop message dialog appears |
      | 12/31/07  | A stop message dialog appears |

  Scenario Outline: Decimal validation with equal criteria
    When "Decimal" is selected from Allow
    And the Error Alert tab is opened with error message enabled
    And "<input>" is entered in the range and Enter is pressed
    Then "<result>"

    Examples:
      | input        | result                        |
      | 0.33333333   | No message dialog             |
      | =1/3         | No message dialog             |
      | 0.3          | A stop message dialog appears |
      | 0.333333333  | A stop message dialog appears |
      | letters      | A stop message dialog appears |

  Scenario Outline: Date validation with not between criteria
    When "Date" is selected from Allow
    And the Error Alert tab is opened with error message enabled
    And "<input>" is entered in the range and Enter is pressed
    Then "<result>"

    Examples:
      | input                                    | result                        |
      | 12/31/07                                 | No message dialog             |
      | 03/02/08                                 | No message dialog             |
      | 01/01/08                                 | A stop message dialog appears |
      | 03/01/08                                 | A stop message dialog appears |
      | 01/02/08                                 | A stop message dialog appears |
      | 02/29/08                                 | A stop message dialog appears |
      | some letters                             | A stop message dialog appears |
      | number between 39448 and 39508 (included) | A stop message dialog appears |

  Scenario Outline: Whole numbers validation with less than or equal criteria
    When "Whole Numbers" is selected from Allow
    And the Error Alert tab is opened with error message enabled
    And "<input>" is entered in the range and Enter is pressed
    Then "<result>"

    Examples:
      | input   | result                        |
      | 99      | No message dialog             |
      | 100     | No message dialog             |
      | 101     | A stop message dialog appears |
      | 45.5    | A stop message dialog appears |
      | letters | A stop message dialog appears |