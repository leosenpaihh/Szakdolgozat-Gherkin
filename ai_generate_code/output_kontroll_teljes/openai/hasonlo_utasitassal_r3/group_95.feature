# Csoport: 95
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html

Feature: Functionality of Data Validation in Application

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario Outline: Selecting cell ranges for data validity
    When I click 'Data-)Validity...'
    Then the 'Validity' dialog should pop up
    And I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I put mouse focus into 'Value' edit
    Then the Validity-Reference Dialog should present as a modeless dialog
    And I click the cell ranges outside the dialog, press mouse left button, and drag mouse slips over the target cell range "<cell_range>"
    Then hover indicate should show as the red solid line
    And I release mouse left button when the selection of the target cell range is complete
    Then hover indicate should show as the blue solid line
    And I switch back to 'Validity' dialog
    And I click 'OK' button in the dialog
    Then a message box should pop up

  Examples:
    | cell_range            |
    | "$A.$C$12:$E$15"     |
    | "$A.$H$8:$I$11"      | 

  Scenario: Picking up date area with mouse
    When I click 'Data-)Validity...'
    Then the 'Validity' dialog should pop up
    And I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I put mouse focus into 'Value' Field
    Then the Validity-Reference Dialog should present as a modeless dialog
    And I click the cell ranges outside the dialog, press mouse left button, and drag mouse slips over the target cell range "$A.$C$12:$E$15"
    Then hover indicate should show as the red solid line
    And I release mouse left button when the selection of the target cell is complete
    Then hover indicate should show as the blue solid line
    And I keep mouse cursor outside the 'Validity' dialog, press mouse left button, and drag mouse slips over other cell range "$A.$H$8:$I$11"
    Then hover indicate should show as the red solid line
    And I release mouse left button when the selection of the target cell is complete
    Then hover indicate should show as the blue solid line
