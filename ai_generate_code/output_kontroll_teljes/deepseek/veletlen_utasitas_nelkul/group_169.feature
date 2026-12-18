# Csoport: 169
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Text and cell properties alignment shrink to fit cell size and data validity cell range input

  Scenario: Verify shrink to fit cell size property can be applied and modified properly
    Given New a spreadsheet
    Then New spreadsheet is created
    When Input many texts into a cell, so that texts can not display completely in one cell, then select the cell
    And Enter 'Format Cells' dialog then active Alignment tab page
    And Click on Shrink to fit cell size several times
    Then State of Shrink to fit cell size changes between 'Checked' and 'Unchecked'
    When Check on Shrink to fit cell size, then click OK button
    Then Texts in selected cell display properly
    When Select a cell range which covers the cell mentioned in step 2
    Then Cells are selected
    When Check Shrink to fit cell size in Text and Cell Properties dialog
    Then State of Shrink to fit cell size is 'Don't care' if there are more than one states in selected cells
    When Click on Shrink to fit cell size several times
    Then State of Shrink to fit cell size changes among 'Checked', 'Unchecked' and 'Don't care'
    When Set Shrink to fit cell size as 'Don't care' then click OK button
    Then Cells in selected range should keep original state respectively
    When Repeat steps 6 and 7, then set Shrink to fit cell size as 'Unchecked' and click OK button
    Then None cell in selected range is shrank
    When Repeat steps 6 and 7, then set Shrink to fit cell size as 'Checked' and click OK button
    Then All cells in selected range are shrank
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    And Re-open the file and check
    Then Shrank states should be saved properly

  Scenario: Verify manual input and mouse select data to value field via cell range shrink
    Given Launch application
    Then Application is launched successfully
    When New a SC document
    Then Document is created successfully
    When Click 'Data-)Validity...'
    Then 'Validity' dialog pop up
    When Switch 'Criteria' tab,select 'Cell range' from 'Allow' then click 'Shrink' button
    Then Shrink window pop up
    When Directly input legal value into shrink window (eg:"$A.$C$12:$E$15") then click 'Shrink' button
    Then Shrink window close,switch back to 'Validity' dialog
    When Click 'OK' button in 'Validity' dialog
    Then
    And
    And Manual Importance:
