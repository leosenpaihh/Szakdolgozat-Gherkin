# Csoport: 45
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html

Feature: Text and Cell Properties Alignment and Effects

  Scenario: AOOTest-274 Verify alignment reference edge properties
    Given New a spreadsheet
    When Input texts into a cell, then select the cell
    And Enter Format Cells dialog then active Alignment tab page
    And Select an option of reference edge, then click OK button
    Then Specific option should be applied
    When Change text degrees via sidebar or dialog
    Then Texts should be rotated properly
    When Repeat step 5 several times
    Then Ditto
    When Repeat steps 2 to 6 several times, try different reference edge options
    Then Ditto
    When Select a cell range which covers the cell mentioned in step 2
    Then Cells are selected
    And None option is selected if there are more than one reference edge options in selected range
    When Select an option of reference edge, then click OK button
    Then Specific option should be applied
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    Then File should be saved properly

  Scenario: AOOTest-280 Verify strikethrough effect properties
    Given New a spreadsheet
    When Input data into a cell, then select the cell
    And Enter Format Cells dialog then active Font Effects tab page
    And Select an option from strikethrough list, then click OK button
    Then Preview in preview field should update, and after click OK button strikethrough is applied properly
    When Repeat steps 3 and 4 several times, try different strikethroughs
    Then Ditto
    When Select a cell range which covers the cell mentioned in step 2
    Then Cells are selected
    And Strikethrough is blank if there are more than one strikethroughs in selected range
    When Select a strikethrough, then click OK button
    Then Preview in preview field should update, and after click OK button, strikethrough is applied to all selected cells
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    Then Applied strikethrough should be saved properly

  Scenario: AOOTest-718 Verify horizontal alignment properties
    Given New a spreadsheet
    When Input texts into a cell, then select the cell
    And Enter Text and Cell Properties dialog then active Alignment tab page
    And Select an option from Horizontal list, then click OK button
    Then Contents in cell are horizontally aligned
    When Repeat steps 3 and 4 several times, try different horizontal options
    Then Ditto
    When Select a cell range which covers the cell mentioned in step 2
    Then Cells are selected
    And Horizontal alignment is blank if there are more than one horizontal alignments in selected range
    When Select an option from Horizontal list, then click OK button
    Then Contents in all cells in selected range are horizontally aligned
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    Then Applied horizontal alignments should be saved properly

  Feature: Text and Cell Properties Alignment Text direction
  Background:
    Given AOO is installed under certain locale
    And Launch AOO
    And Check on 'Enable for complex texts layout(CTL)' in 'Tools-) Options-) Language Settings -) Languages' to show CTL font properties in Text and Cell Properties dialog

  Scenario: AOOTest-720 Verify text direction properties
    Given New a spreadsheet
    When Input texts into a cell, then select the cell
    And Enter Text and Cell Properties dialog then active Alignment tab page
    And Select an option from Text direction list, then click OK button
    Then Specific text direction should be applied properly
    When Repeat steps 2 to 4 several times, try different options
    Then Ditto
    When Select a cell range which covers the cell mentioned in step 2
    Then Cells are selected
    And Text direction is blank if there are more than one direction options in selected range
    When Select an option from Text direction, then click OK button
    Then Specific text direction should be applied properly to contents in all selected cells
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    Then File should be saved properly
