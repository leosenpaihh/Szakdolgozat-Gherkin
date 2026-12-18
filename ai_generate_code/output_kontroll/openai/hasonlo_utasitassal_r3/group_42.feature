# Csoport: 42
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Validate input functionality in the shrink window

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully
    And the 'Validity' dialog pops up

  Scenario Outline: Input value into shrink window
    When I switch to the 'Criteria' tab
    And select 'Cell range' from 'Allow'
    And click the 'Shrink' button
    And directly input legal value into the shrink window "<input_value>" 
    And click the 'Shrink' button
    Then the shrink window closes
    And I switch back to the 'Validity' dialog
    And I click the 'OK' button in the 'Validity' dialog
    And I input legal character into the cell to check if the criteria works
    Then the criteria works normally

    Examples:
      | input_value            |
      | "$A.$C$12:$E$15"      |

  Scenario: Combine manual input and mouse select data to value field
    When I switch to the 'Criteria' tab
    And select 'Cell range' from 'Allow'
    And click the 'Shrink' button
    And directly input legal value into the shrink window "$A.$C$12:$E$15"
    And click the 'Shrink' button
    Then the shrink window closes
    And I switch back to the 'Validity' dialog
    And I click the 'OK' button in the 'Validity' dialog
