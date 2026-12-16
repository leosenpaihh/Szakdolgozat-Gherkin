# Cluster: 42
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Validate Data Input Functionality in Application

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully
    And the 'Validity' dialog is opened

  Scenario Outline: Input value into shrink window and verify criteria
    When I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow' 
    And I click the 'Shrink' button
    And I directly input `<value>` into the shrink window
    And I click the 'Shrink' button
    Then the shrink window closes and I switch back to the 'Validity' dialog
    And I click the 'OK' button in the 'Validity' dialog
    And I input legal character into the cell to check if the criteria works
    Then the criteria works normally

  Examples:
    | value                        |
    | "$A.$C$12:$E$15"            |
    | "$A.$C$12:$E$15"            |