# Csoport: 42
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Validity cell range selection via shrink window

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario Outline: Directly input value into shrink window for validity cell range
    When the user clicks 'Data->Validity...'
    Then the 'Validity' dialog pops up
    When the user switches to the 'Criteria' tab and selects '<allowOption>' from 'Allow'
    And clicks the 'Shrink' button
    Then the shrink window pops up
    When the user directly inputs a legal value '<rangeValue>' into the shrink window
    And clicks the 'Shrink' button
    Then the shrink window closes and returns to the 'Validity' dialog
    When the user clicks the 'OK' button in the 'Validity' dialog
    And inputs a legal character into the cell to check if the criteria works
    Then the criteria works normally

    Examples:
      | allowOption | rangeValue        |
      | Cell range  | $A.$C$12:$E$15    |

  Scenario Outline: Combine manual input and mouse selection for validity cell range
    When the user clicks 'Data->Validity...'
    Then the 'Validity' dialog pops up
    When the user switches to the 'Criteria' tab and selects '<allowOption>' from 'Allow'
    And clicks the 'Shrink' button
    Then the shrink window pops up
    When the user combines manual input and mouse selection of '<rangeValue>' into the value field
    And clicks the 'Shrink' button
    Then the shrink window closes and returns to the 'Validity' dialog
    When the user clicks the 'OK' button in the 'Validity' dialog
    Then the cell range is applied successfully

    Examples:
      | allowOption | rangeValue        |
      | Cell range  | $A.$C$12:$E$15    |
