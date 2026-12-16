# Cluster: 42
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
Feature: Function directly input value into shrink window

Scenario: Input value directly into shrink window for validity criteria
  Given Launch application
  Then Application is launched successfully
  When New a SC document
  Then Document is created successfully
  When Click 'Data-)Validity...'
  Then 'Validity' dialog pop up
  When Switch 'Criteria' tab,select 'Cell range' from 'Allow' then click 'Shrink' button
  Then Shrink window pop up
  When Directly input legal value into shrink window (eg:“$A.$C$12:$E$15”) then click 'Shrink' button
  Then Shrink window close,switch back to 'Validity' dialog
  When Click 'OK' button in 'Validity' dialog
  And Input legal character into cell to  check if the Criteria does work
  Then Criteria work. normally

# Source: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html
Feature: Data validity manual input and mouse selection

  Scenario: Combine manual input and mouse select data to value field
    Given Launch application
    Then Application is launched successfully
    When New a SC document
    Then Document is created successfully
    When Click 'Data->Validity...'
    Then 'Validity' dialog pop up
    When Switch 'Criteria' tab, select 'Cell range' from 'Allow' then click 'Shrink' button
    Then Shrink window pop up
    When Directly input legal value into shrink window (eg:"$A.$C$12:$E$15") then click 'Shrink' button
    Then Shrink window close, switch back to 'Validity' dialog
    When Click 'OK' button in 'Validity' dialog
    Then Manual input and mouse select data to value field is verified successfully

