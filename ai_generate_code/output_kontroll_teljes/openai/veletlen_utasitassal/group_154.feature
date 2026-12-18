# Csoport: 154
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html

Feature: Chart Creation and Data Validity Testing

  Background:
    Given I am in the Writer application

  Scenario: Create all type chart in Writer with default variable
    When I create all type chart in Writer
    Then the chart should be created successfully

  Scenario Outline: Validate date inputs in a specified range
    Given I select a cell range and click menu 'Data - Validity'
    And I select 'Date' from 'Allow'
    And I navigate to 'Error Alert' tab
    And I check 'Show error message when invalid values are entered'
    And I input some messages in 'Error message' 
    And I click ok
    When I input "<date_input>" in the range and press 'Enter'
    Then "<expected_result>"

    Examples:
      | date_input   | expected_result                                              |
      | 12/31/07     | No message dialog                                            |
      | 03/02/08     | No message dialog                                            |
      | 01/01/08     | A stop message dialog appears                                |
      | 03/01/08     | A stop message dialog appears                                |
      | 01/02/08     | A stop message dialog appears                                |
      | 02/29/08     | A stop message dialog appears                                |
      | letters       | A stop message dialog appears                                |
      | 39447        | A stop message dialog appears                                |
      | 39448        | The number you input is accepted                             |
      | 39508        | The number you input is accepted                             |
      | 39509        | A stop message dialog appears                                |
