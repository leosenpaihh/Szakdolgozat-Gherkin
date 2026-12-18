# Csoport: 154
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html

Feature: Chart Creation and Data Validity

  Scenario: Create all type chart in Writer using default variable
    Given the application is open in Writer
    When the user creates all type chart in Writer
    And the chart uses default variable settings
    Then all chart types should be created successfully

  Scenario Outline: Data validity criteria for date not between
    Given a new spreadsheet is created
    And a cell range is selected
    When the user clicks menu Data - Validity
    And selects the Criteria tab
    And selects Date from Allow
    And selects Error Alert tab
    And checks Show error message when invalid values are entered
    And inputs error messages in Error message
    And clicks OK
    Then the Validity dialog is closed
    When the user inputs <value> in the range
    And presses Enter
    Then <result>
    When the user presses Enter
    Then <after_enter_result>

    Examples:
      | value                                       | result                    | after_enter_result                          |
      | 12/31/07                                    | No message dialog         | No message dialog                           |
      | 03/02/08                                    | No message dialog         | No message dialog                           |
      | 01/01/08                                    | A stop message dialog appears | The date is not accepted                |
      | 03/01/08                                    | A stop message dialog appears | The date is not accepted                |
      | 01/02/08                                    | A stop message dialog appears | The date is not accepted                |
      | 02/29/08                                    | A stop message dialog appears | The date is not accepted                |
      | some letters                                | A stop message dialog appears | The text is not accepted                |
      | number between 39448 and 39508 (included)   | A stop message dialog appears | The number is not accepted              |
