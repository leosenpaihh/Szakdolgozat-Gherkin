# Csoport: 42
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Directly input value into shrink window

  Scenario: Directly input legal value into shrink window in Validity dialog
    Given the application is launched successfully
    And a new SC document is created successfully
    When the user clicks 'Data->Validity...'
    Then the 'Validity' dialog pops up
    When the user switches to 'Criteria' tab, selects 'Cell range' from 'Allow', and clicks 'Shrink' button
    Then the Shrink window pops up
    When the user directly inputs a legal value into the shrink window (e.g., "$A.$C$12:$E$15") and clicks 'Shrink' button
    Then the Shrink window closes and switches back to the 'Validity' dialog
    When the user clicks 'OK' button in the 'Validity' dialog
    And the user inputs a legal character into a cell to check if the Criteria works
    Then the Criteria works normally

  Scenario: Combine manual input and mouse selection for value field
    Given the application is launched successfully
    And a new SC document is created successfully
    When the user clicks 'Data->Validity...'
    Then the 'Validity' dialog pops up
    When the user switches to 'Criteria' tab, selects 'Cell range' from 'Allow', and clicks 'Shrink' button
    Then the Shrink window pops up
    When the user directly inputs a legal value into the shrink window (e.g., "$A.$C$12:$E$15") and clicks 'Shrink' button
    Then the Shrink window closes and switches back to the 'Validity' dialog
    When the user clicks 'OK' button in the 'Validity' dialog
