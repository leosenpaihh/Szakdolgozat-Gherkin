# Csoport: 45
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html

Feature: Text and Cell Properties

  Scenario: AOOTest-274 Extend Text Cell Properties Alignment Reference Edge
    Given a new spreadsheet is created
    When I input texts into a cell and select the cell
    And I enter the Format Cells dialog and activate the Alignment tab page
    And I select an option of reference edge and click OK
    Then the specific option should be applied
    When I change text degrees via sidebar or dialog
    Then texts should be rotated properly
    When I repeat step 5 several times
    Then the result should be the same
    When I repeat steps 2 to 6 several times with different reference edge options
    Then the result should be the same
    When I select a cell range which covers the cell mentioned in step 2
    Then cells are selected
    And none option is selected if there are more than one reference edge options in selected range
    When I select an option of reference edge and click OK
    Then the specific option should be applied
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then the file should be saved properly

  Scenario: AOOTest-280 Extend Text Cell Properties Effects Strikethrough
    Given a new spreadsheet is created
    When I input data into a cell and select the cell
    And I enter the Format Cells dialog and activate the Font Effects tab page
    And I select an option from strikethrough list and click OK
    Then preview in preview field should update and after click OK button strikethrough is applied properly
    When I repeat steps 3 and 4 several times with different strikethroughs
    Then the result should be the same
    When I select a cell range which covers the cell mentioned in step 2
    Then cells are selected
    And strikethrough is blank if there are more than one strikethroughs in selected range
    When I select a strikethrough and click OK
    Then preview in preview field should update and after click OK button strikethrough is applied to all selected cells
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then applied strikethrough should be saved properly

  Scenario: AOOTest-718 Extend Text Cell Properties Alignment Horizontal
    Given a new spreadsheet is created
    When I input texts into a cell and select the cell
    And I enter the Text and Cell Properties dialog and activate the Alignment tab page
    And I select an option from Horizontal list and click OK
    Then contents in cell are horizontally aligned
    When I repeat steps 3 and 4 several times with different horizontal options
    Then the result should be the same
    When I select a cell range which covers the cell mentioned in step 2
    Then cells are selected
    And horizontal alignment is blank if there are more than one horizontal alignments in selected range
    When I select an option from Horizontal list and click OK
    Then contents in all cells in selected range are horizontally aligned
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then applied horizontal alignments should be saved properly

  Scenario: AOOTest-720 Extend Text Cell Properties Alignment Text Direction
    Given AOO is installed under certain locale
    And AOO is launched
    And Enable for complex texts layout CTL is checked in Tools Options Language Settings Languages to show CTL font properties in Text and Cell Properties dialog
    When a new spreadsheet is created
    Then new spreadsheet is created
    When I input texts into a cell and select the cell
    And I enter the Text and Cell Properties dialog and activate the Alignment tab page
    And I select an option from Text direction list and click OK
    Then specific text direction should be applied properly
    When I repeat steps 2 to 4 several times with different options
    Then the result should be the same
    When I select a cell range which covers the cell mentioned in step 2
    Then cells are selected
    And text direction is blank if there are more than one direction options in selected range
    When I select an option from Text direction and click OK
    Then specific text direction should be applied properly to contents in all selected cells
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then the file should be saved properly
