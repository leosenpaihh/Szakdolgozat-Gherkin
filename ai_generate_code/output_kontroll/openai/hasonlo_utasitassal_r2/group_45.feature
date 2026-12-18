# Csoport: 45
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html

Feature: Cell Properties Modification Tests

  Background:
    Given AOO is installed under certain locale
    And AOO is launched
    And a new spreadsheet is created

  Scenario Outline: Verify text cell properties functionality
    Given input texts into a cell, then select the cell
    When enter the Text and Cell Properties dialog then activate the <tab> tab page
    And select an option from the <option> list, then click OK button
    Then <result>
    And repeat steps 3 and 4 several times, try different <option> choices
    And select a cell range which covers the cell mentioned in step 2
    And check <property> in Text and Cell Properties dialog
    Then <check_result>
    When select an option from the <option> list, then click OK button
    Then <final_result>
    And undo several times, then redo several times
    And save and close file
    And re-open the file and check
    Then <file_result>

  Examples:
    | tab         | option               | result                               | property         | check_result                                    | final_result                                                  | file_result                              |
    | Alignment   | reference edge       | Specific option should be applied   | degrees          | None option is selected if there are more than one reference edge options in selected range. | Contents in all cells in selected range are horizontally aligned. | File should be saved properly.          |
    | Font Effects | strikethrough       | Preview in preview field should update | strikethrough    | Strikethrough is blank if there are more than one strikethrough in selected range. | Applied strikethrough should be saved properly.                     |
    | Alignment   | horizontal alignment  | Contents in cell are horizontally aligned | horizontal alignment | Horizontal alignment is blank if there are more than one horizontal alignments in selected range. | Applied horizontal alignments should be saved properly.              |
    | Alignment   | text direction       | Specific text direction should be applied properly | text direction     | Text direction is blank if there are more than one direction options in selected range. | File should be saved properly.                                      |
