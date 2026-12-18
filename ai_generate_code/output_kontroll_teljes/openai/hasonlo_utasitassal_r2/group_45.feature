# Csoport: 45
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html

Feature: Text Cell Properties Modification

  Background:
    Given AOO is installed under certain locale
    And Launch AOO
    
  Scenario Outline: Verify text cell properties can be applied/modified
    Given New a spreadsheet
    Then New spreadsheet is created
    Given Input texts into a cell, then select the cell
    And Enter <dialog> dialog then active <tab> tab page
    When Select an option from <option> list, then click OK button
    Then <result1>
    And Repeat steps <repeat_steps> several times, try different <option>
    Given Select a cell range which covers the cell mentioned in step 2
    Then <result2>
    When Select an option from <option> list, then click OK button
    Then <result3>
    And Undo several times, then redo several times
    Then Undo and redo should perform properly
    And Save and close file
    And Re-open the file and check
    Then <result4>

  Examples:
    | dialog            | tab      | option   | result1                                         | repeat_steps      | result2                                                       | result3                                             | result4                                               |
    | Format Cells     | Alignment | reference edge | New option should be applied                  | steps 2 to 6     | Horizontal alignment is blank if more than one option      | Contents in all cells in selected range are aligned | File should be saved properly                        |
    | Format Cells     | Font Effects | strikethrough | Preview updates and strikethrough applied    | steps 3 and 4    | Strikethrough is blank if more than one strikethrough      | Applied strikethrough should be saved properly    | File should be saved properly                        |
    | Text and Cell Properties | Alignment | horizontal  | Contents in cell are horizontally aligned      | steps 3 and 4    | Horizontal alignment is blank if more than one alignment    | Contents in all cells in selected range are aligned | Applied horizontal alignments should be saved properly |
    | Text and Cell Properties | Alignment | text direction | Specific text direction should be applied     | steps 2 to 4     | Text direction is blank if more than one direction option   | Specific text direction should be applied properly | File should be saved properly                        |
