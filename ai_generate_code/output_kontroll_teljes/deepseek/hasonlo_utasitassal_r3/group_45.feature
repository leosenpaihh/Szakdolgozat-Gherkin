# Csoport: 45
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html

Feature: Text and Cell Properties

  Background:
    Given a new spreadsheet is created

  Scenario: Apply and modify alignment with reference edge
    When I input texts into a cell and select the cell
    And I enter the Format Cells dialog and activate the Alignment tab page
    And I select an option of reference edge and click OK
    Then the specific option should be applied
    When I change text degrees via sidebar or dialog
    Then the texts should be rotated properly
    When I repeat changing text degrees several times
    Then the texts should be rotated properly
    When I repeat selecting different reference edge options several times
    Then the specific option should be applied
    When I select a cell range which covers the cell
    Then the cells are selected
    And no option is selected if there are more than one reference edge options in the selected range
    When I select an option of reference edge and click OK
    Then the specific option should be applied
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then the file should be saved properly

  Scenario Outline: Apply and modify strikethrough effects
    When I input data into a cell and select the cell
    And I enter the Format Cells dialog and activate the Font Effects tab page
    And I select "<strikethrough>" from the strikethrough list and click OK
    Then the preview in the preview field should update
    And after clicking OK the strikethrough is applied properly
    When I repeat selecting different strikethroughs several times
    Then the strikethrough is applied properly
    When I select a cell range which covers the cell
    Then the cells are selected
    And the strikethrough is blank if there are more than one strikethroughs in the selected range
    When I select a strikethrough and click OK
    Then the preview in the preview field should update
    And after clicking OK the strikethrough is applied to all selected cells
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then the applied strikethrough should be saved properly

    Examples:
      | strikethrough |
      | Single        |
      | Double        |
      | None          |

  Scenario Outline: Apply and modify horizontal alignment
    When I input texts into a cell and select the cell
    And I enter the Text and Cell Properties dialog and activate the Alignment tab page
    And I select "<horizontal>" from the Horizontal list and click OK
    Then the contents in the cell are horizontally aligned
    When I repeat selecting different horizontal options several times
    Then the contents in the cell are horizontally aligned
    When I select a cell range which covers the cell
    Then the cells are selected
    And the horizontal alignment is blank if there are more than one horizontal alignments in the selected range
    When I select an option from the Horizontal list and click OK
    Then the contents in all cells in the selected range are horizontally aligned
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then the applied horizontal alignments should be saved properly

    Examples:
      | horizontal |
      | Left       |
      | Center     |
      | Right      |
      | Justified  |

  Scenario Outline: Apply and modify text direction with CTL enabled
    Given Enable for complex texts layout (CTL) is checked in Tools Options Language Settings Languages
    When I input texts into a cell and select the cell
    And I enter the Text and Cell Properties dialog and activate the Alignment tab page
    And I select "<direction>" from the Text direction list and click OK
    Then the specific text direction should be applied properly
    When I repeat selecting different text direction options several times
    Then the specific text direction should be applied properly
    When I select a cell range which covers the cell
    Then the cells are selected
    And the text direction is blank if there are more than one direction options in the selected range
    When I select an option from the Text direction list and click OK
    Then the specific text direction should be applied properly to contents in all selected cells
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then the file should be saved properly

    Examples:
      | direction    |
      | Left-to-right |
      | Right-to-left |
