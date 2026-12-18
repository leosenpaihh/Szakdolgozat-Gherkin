# Csoport: 95
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html

Feature: Data Validity Cell Range Selection

  Scenario: AOOTest-403 FunctionSelect multiple cell range
    Given the application is launched
    And a new spreadsheet document is created
    When I click 'Data' then 'Validity'
    Then the 'Validity' dialog pops up
    When I switch to 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I put mouse focus into 'Value' edit
    Then the 'Validity-Reference' dialog is presented as a modeless dialog
    When I click and drag across cell range "$A.$C$12:$E$15" outside the dialog
    Then the hover indicator shows a red solid line
    When I release the mouse button
    Then the hover indicator shows a blue solid line
    When I switch back to 'Validity' dialog
    And I click 'OK'
    Then a message box pops up

  Scenario: AOOTest-404 FunctionUse mouse pick up date area
    Given the application is launched
    And a new spreadsheet document is created
    When I click 'Data' then 'Validity'
    Then the 'Validity' dialog pops up
    When I switch to 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I put mouse focus into 'Value' Field
    Then the 'Validity-Reference' dialog is presented as a modeless dialog
    When I click and drag across cell range "$A.$C$12:$E$15" outside the dialog
    Then the hover indicator shows a red solid line
    When I release the mouse button
    Then the hover indicator shows a blue solid line
    When I click and drag across cell range "$A.$H$8:$I$11" outside the dialog
    Then the hover indicator shows a red solid line
    When I release the mouse button
    Then the hover indicator shows a blue solid line
