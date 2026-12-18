# Csoport: 95
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html

Feature: Cell range selection in Validity dialog

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully
    And the Validity dialog is opened via Data->Validity

  Scenario: Select a cell range by dragging with the mouse
    When I switch to the Criteria tab
    And I select Cell range from the Allow dropdown
    And I place mouse focus into the Value edit field
    Then the Validity-Reference Dialog should be presented as a modeless dialog
    When I press the left mouse button and drag over the target cell range "$A.$C$12:$E$15"
    Then the hover indicator should show as a red solid line
    When I release the left mouse button to complete the selection
    Then the hover indicator should show as a blue solid line
    When I switch back to the Validity dialog and click OK
    Then a message box should pop up

  Scenario: Select multiple cell ranges by dragging with the mouse
    When I switch to the Criteria tab
    And I select Cell range from the Allow dropdown
    And I place mouse focus into the Value field
    Then the Validity-Reference Dialog should be presented as a modeless dialog
    When I press the left mouse button and drag over the target cell range "$A.$C$12:$E$15"
    Then the hover indicator should show as a red solid line
    When I release the left mouse button to complete the selection
    Then the hover indicator should show as a blue solid line
    When I keep the mouse cursor outside the Validity dialog and drag over another cell range "$A.$H$8:$I$11"
    Then the hover indicator should show as a red solid line
    When I release the left mouse button to complete the selection
    Then the hover indicator should show as a blue solid line
