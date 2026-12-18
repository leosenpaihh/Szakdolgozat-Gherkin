# Csoport: 42
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Data Validity Testing

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully
    And the 'Validity' dialog is open

  Scenario Outline: Test input values into the shrink window
    When I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I click the 'Shrink' button
    Then the shrink window should pop up
    When I directly input a legal value "<value>" into the shrink window
    And I click the 'Shrink' button
    Then the shrink window should close and switch back to the 'Validity' dialog
    When I click the 'OK' button in the 'Validity' dialog
    Then I should input a legal character into the cell to check if the criteria works

  Examples:
    | value                  |
    | "$A.$C$12:$E$15"      |
    | "$A.$C$12:$E$15"      |
