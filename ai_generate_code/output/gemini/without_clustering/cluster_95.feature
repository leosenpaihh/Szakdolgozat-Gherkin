# Cluster: 95
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
Feature: Function Select multiple cell range

  Scenario: Select multiple cell range in Validity dialog
    Given the application is launched successfully
    And a new SC document is created successfully
    When I click 'Data' then 'Validity...'
    Then the 'Validity' dialog should pop up
    When I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I put mouse focus into the 'Value' edit
    Then the 'Validity-Reference' dialog should be a modeless dialog
    When I click the cell ranges outside the dialog
    And I press the mouse left button and drag over the target cell range "$A.$C$12:$E$15"
    Then the hover indicate should show as a red solid line
    When I release the mouse left button
    Then the hover indicate should show as a blue solid line
    When I switch back to the 'Validity' dialog
    And I click the 'OK' button in the dialog
    Then a message box should pop up

# Source: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html
Feature: Mouse pick up date area

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario: FunctionUse_mouse_pick_up_date_area_00091
    Given the 'Validity' dialog is popped up from 'Data->Validity...'
    When I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I put mouse focus into the 'Value' field
    Then the 'Validity-Reference' dialog should be presented as a modeless dialog
    When I click and drag across the cell range "$A.$C$12:$E$15" outside the dialog
    Then the hover indicator should show as a red solid line
    When I release the mouse left button
    Then the hover indicator should show as a blue solid line
    When I click and drag across the cell range "$A.$H$8:$I$11" outside the dialog
    Then the hover indicator should show as a red solid line
    When I release the mouse left button
    Then the hover indicator should show as a blue solid line

