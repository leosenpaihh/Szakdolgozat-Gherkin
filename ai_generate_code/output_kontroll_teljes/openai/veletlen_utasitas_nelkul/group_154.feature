# Csoport: 154
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html

Feature: Chart Creation and Data Validity Testing

  Background:
    Given the Writer application is open

  Scenario: Create all type chart in Writer
    When I create all type chart with default variables
    Then the chart should be created successfully

  Scenario: Validate date criteria in data
    When I select a cell range and click menu 'Data - Validity'
    And I select the 'Criteria' tab
    And I select 'Date' from 'Allow'
    And I select 'Error Alert' tab
    And I check 'Show error message when invalid values are entered'
    And I input some messages in 'Error message'
    And I click ok
    Then the validity dialog is closed

    When I input '12/31/07' in the range and press 'Enter'
    Then there should be no message dialog

    When I input '03/02/08' in the range and press 'Enter'
    Then there should be no message dialog

    When I input '01/01/08' in the range and press 'Enter'
    Then a stop message dialog should appear

    When I press 'Enter'
    Then the date I input is not accepted

    When I input '03/01/08' in the range and press 'Enter'
    Then a stop message dialog should appear
    
    When I press 'Enter'
    Then the date I input is not accepted

    When I input '01/02/08' in the range and press 'Enter'
    Then a stop message dialog should appear

    When I press 'Enter'
    Then the date I input is not accepted

    When I input '02/29/08' in the range and press 'Enter'
    Then a stop message dialog should appear

    When I press 'Enter'
    Then the date I input is not accepted

    When I input some letters in the range and press 'Enter'
    Then a stop message dialog should appear

    When I press 'Enter'
    Then the text I input is not accepted

    When I input a number between 39448 and 39508 (included) in the range and press 'Enter'
    Then a stop message dialog should appear

    When I press 'Enter'
    Then the number I input is not accepted
