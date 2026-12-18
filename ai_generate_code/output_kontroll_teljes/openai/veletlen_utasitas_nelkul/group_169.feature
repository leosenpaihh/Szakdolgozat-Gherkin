# Csoport: 169
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Text Cell Properties Alignment Shrink to Fit

  Background:
    Given a new spreadsheet is created

  Scenario: Verify Shrink to fit cell size functionality
    When I input many texts into a cell so that texts cannot display completely in one cell
    And I select the cell
    And I enter 'Format Cells' dialog then activate Alignment tab page
    And I click on Shrink to fit cell size several times
    Then the state of Shrink to fit cell size changes between 'Checked' and 'Unchecked'
    When I check on Shrink to fit cell size then click OK button
    Then texts in selected cell display properly
    When I select a cell range which covers the cell mentioned in step 2
    Then cells are selected
    When I check Shrink to fit cell size in Text and Cell Properties dialog
    Then the state of Shrink to fit cell size is 'Don't care' if there are more than one state in selected cells
    When I click on Shrink to fit cell size several times
    Then the state of Shrink to fit cell size changes among 'Checked', 'Unchecked' and 'Don't care'
    When I set Shrink to fit cell size as 'Don't care' then click OK button
    Then cells in selected range should keep original state respectively
    When I repeat steps 6 and 7, then set Shrink to fit cell size as 'Unchecked' and click OK button
    Then none of the cells in selected range is shrank
    When I repeat steps 6 and 7, then set Shrink to fit cell size as 'Checked' and click OK button
    Then all cells in selected range are shrank
    When I undo several times then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    When I re-open the file and check
    Then shrank states should be saved properly


Feature: Function Combine Manual Input and Mouse Select Data to Value Field

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario: Verify data validity with shrink functionality
    When I click 'Data-)Validity...'
    Then the 'Validity' dialog pops up
    When I switch to 'Criteria' tab, select 'Cell range' from 'Allow' then click 'Shrink' button
    Then the shrink window pops up
    When I directly input legal value into shrink window (eg: "$A.$C$12:$E$15") then click 'Shrink' button
    Then the shrink window closes and switches back to 'Validity' dialog
    When I click 'OK' button in 'Validity' dialog
    Then the manual importance should be considered
