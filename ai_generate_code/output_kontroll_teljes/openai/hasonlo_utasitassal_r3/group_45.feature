# Csoport: 45
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html

Feature: Cell Properties Modification

  Background:
    Given AOO is installed under certain locale
    And I launch AOO
    And I check on 'Enable for complex texts layout (CTL)' in 'Tools - Options - Language Settings - Languages'

  Scenario Outline: Verify cell properties can be modified properly
    Given New a spreadsheet
    When I input texts into a cell, then select the cell
    And I enter Text and Cell Properties dialog then active <tab> tab page
    And I select an option from <property> list, then click OK button
    Then <expected_result>
    And I repeat the above steps several times, trying different <property> options
    When I select a cell range which covers the cell mentioned in step 2
    Then <check_result>
    And I select an option from <property> list, then click OK button
    Then <apply_result>
    And I undo several times, then redo several times
    Then undo and redo should perform properly
    And I save and close file
    When I re-open the file and check
    Then <save_result>

  Examples:
    | tab     | property            | expected_result                                                | check_result                                                      | apply_result                                        | save_result                                |
    | Alignment | Alignment           | New spreadsheet is created                                   | Alignment is blank if there are more than one alignment in selected range | Contents in all cells in selected range are horizontally aligned | Applied alignments should be saved properly      |
    | Effects | Strikethrough       | New spreadsheet is created                                   | Strikethrough is blank if there are more than one strikethrough in selected range | Preview in preview field should update, and after click OK button, strikethrough is applied to all selected cells | Applied strikethrough should be saved properly |
    | Text Direction | Text direction   | New spreadsheet is created                                   | Text direction is blank if there are more than one direction options in selected range | Specific text direction should be applied properly to contents in all selected cells | File should be saved properly                      |
