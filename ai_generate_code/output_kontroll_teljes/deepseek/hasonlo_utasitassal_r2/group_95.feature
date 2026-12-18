# Csoport: 95
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html

Feature: Cell range selection in Validity dialog

  Scenario: Select multiple cell ranges outside the Validity dialog
    Given the application is launched successfully
    And a new SC document is created successfully
    When I click Data->Validity
    Then the Validity dialog pops up
    When I switch to the Criteria tab and select Cell range from Allow
    And I put mouse focus into the Value edit
    Then the Validity-Reference dialog appears as a modeless dialog
    When I click outside the dialog and drag the mouse over the target cell range "$A.$C$12:$E$15"
    Then the hover indicator shows as a red solid line
    When I release the mouse left button to complete the selection
    Then the hover indicator shows as a blue solid line
    When I switch back to the Validity dialog and click OK
    Then a message box pops up

  Scenario: Use mouse to pick up date area
    Given the application is launched successfully
    And a new SC document is created successfully
    When I click Data->Validity
    Then the Validity dialog pops up
    When I switch to the Criteria tab and select Cell range from Allow
    And I put mouse focus into the Value field
    Then the Validity-Reference dialog appears as a modeless dialog
    When I click outside the dialog and drag the mouse over the target cell range "$A.$C$12:$E$15"
    Then the hover indicator shows as a red solid line
    When I release the mouse left button to complete the selection
    Then the hover indicator shows as a blue solid line
    When I keep the mouse cursor outside the Validity dialog and drag over another cell range "$A.$H$8:$I$11"
    Then the hover indicator shows as a red solid line
    When I release the mouse left button to complete the selection
    Then the hover indicator shows as a blue solid line
