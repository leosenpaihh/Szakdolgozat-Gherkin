# Csoport: 42
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Input Values into Shrink Window

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully
    And the 'Validity' dialog is displayed

  Scenario Outline: Input legal value into shrink window
    When I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow' 
    And I click the 'Shrink' button
    And I directly input "<value>" into the shrink window 
    And I click the 'Shrink' button
    Then the shrink window closes and I switch back to the 'Validity' dialog
    And I click the 'OK' button in the 'Validity' dialog
    And I input legal character into the cell to check if the criteria works
    Then the criteria works normally

  Examples:
    | value                       |
    | "$A.$C$12:$E$15"           |
    | "$A.$C$12:$E$15"           |
