# Csoport: 95
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html

Feature: Function Select and Use Date Area

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario: Select multiple cell range
    When I click 'Data-)Validity...'
    Then 'Validity' dialog should pop up
    And I switch to 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I put mouse focus into 'Value' edit
    Then the Validity-Reference Dialog should be presented as a modeless dialog
    When I click the cell ranges outside the dialog
    And I press mouse left button and drag mouse slips over the target cell range
    Then hover indicate should show as the red solid line
    When I release mouse left button when completed the selection of the target cell range
    Then hover indicate should show as the blue solid line
    When I switch back to 'Validity' dialog
    And I click 'OK' button in the dialog
    Then a msgbox should pop up

  Scenario: Use mouse to pick up date area
    When I click 'Data-)Validity...'
    Then 'Validity' dialog should pop up
    And I switch to 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I put mouse focus into 'Value' Field
    Then the Validity-Reference Dialog should be presented as a modeless dialog
    When I click the cell ranges outside the dialog
    And I press mouse left button and drag mouse slips over the target cell range
    Then hover indicate should show as the red solid line
    When I release mouse left button when completed the selection of the target cell
    Then hover indicate should show as the blue solid line
    When I keep mouse cursor outside the 'Validity' dialog
    And I press mouse left button and drag mouse slips over another cell range
    Then hover indicate should show as the red solid line
    When I release mouse left button when completed the selection of the target cell
    Then hover indicate should show as the blue solid line
