# Cluster: 95
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
Feature: FunctionSelect multiple cell range

  Scenario: AOOTest-403_FunctionSelect_multiple_cell_range_00090
    Given Launch application
    Then Application is launched successfully.
    When New a SC document.
    Then Document is created successfully.
    When Click 'Data->Validity...'.
    Then 'Validity' dialog pop up.
    When Switch to 'Criteria' tab, select 'Cell range' from 'Allow' then put mouse focus into 'Value' edit
    Then The Validity-Reference Dialog should presentation as a modaless dialog.
    When Click the cell ranges outside the dialog, press mouse left button, and drag mouse slips over the target cell range (eg: "$A.$C$12:$E$15")
    Then Hover indicate show as the red solid line
    When Release mouse left button when complete the selection of the target cell range.
    Then Hover indicate show as the blue solid line
    When Switch back to 'Validity' dialog, and then click 'OK' button in the dialog
    Then Msgbox pop up
    And Manual
    And Importance:

# Source: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html
Feature: AOOTest-404 FunctionUse mouse pick up date area

Scenario: Select cell range from Validity dialog using mouse
  Given Launch application
  Then Application is launched successfully
  When New a SC document
  Then Document is created successfully
  When Click 'Data->Validity...'
  Then 'Validity' dialog pop up
  When Switch to 'Criteria' tab, select 'Cell range' from 'Allow' then put mouse focus into 'Value' Field
  Then The Validity-Reference Dialog should presentation as a modeless dialog
  When Click the cell ranges outside the dialog, press mouse left button, and drag mouse slips over the target cell range (eg: "$A.$C$12:$E$15")
  Then Hover indicate show as the red solid line
  When Release mouse left button when complete the selection of the target cell
  Then Hover indicate show as the blue solid line
  When Keeping mouse cursor outside the 'Validity' dialog, press mouse left button, and drag mouse slips over other cell range (eg: "$A.$H$8:$I$11")
  Then Hover indicate show as the red solid line
  When Release mouse left button when complete the selection of the target cell
  Then Hover indicate show as the blue solid line
  And Manual
  And Importance:

