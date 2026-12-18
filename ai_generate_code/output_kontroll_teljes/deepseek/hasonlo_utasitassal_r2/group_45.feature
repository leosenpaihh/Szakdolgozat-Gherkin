# Csoport: 45
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html

Feature: Text and cell properties alignment and effects

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Apply and verify alignment reference edge
    Given texts are entered into a cell
    And the cell is selected
    When the Format Cells dialog is opened and the Alignment tab is activated
    And the reference edge option "<reference_edge>" is selected and confirmed
    Then the specific reference edge option should be applied
    When the text degrees are changed
    Then the texts should be rotated properly
    When steps are repeated several times with different reference edge options
    Then the behavior should be consistent
    When a cell range covering the modified cell is selected
    Then the cells are selected
    And the reference edge in the dialog should show no option selected when multiple options exist in the range
    When the reference edge option "<reference_edge>" is selected and confirmed
    Then the specific reference edge option should be applied
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is re-opened
    Then the file should be saved properly

    Examples:
      | reference_edge |
      | top            |
      | bottom         |
      | left           |
      | right          |

  Scenario Outline: Apply and verify font effects strikethrough
    Given data is entered into a cell
    And the cell is selected
    When the Format Cells dialog is opened and the Font Effects tab is activated
    And the strikethrough option "<strikethrough>" is selected and confirmed
    Then the preview should update and the strikethrough should be applied properly
    When steps are repeated several times with different strikethrough options
    Then the behavior should be consistent
    When a cell range covering the modified cell is selected
    Then the cells are selected
    And the strikethrough field should be blank when multiple strikethroughs exist in the range
    When the strikethrough option "<strikethrough>" is selected and confirmed
    Then the preview should update and the strikethrough should be applied to all selected cells
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is re-opened
    Then the applied strikethrough should be saved properly

    Examples:
      | strikethrough |
      | none          |
      | single        |
      | double        |

  Scenario Outline: Apply and verify horizontal alignment
    Given texts are entered into a cell
    And the cell is selected
    When the Text and Cell Properties dialog is opened and the Alignment tab is activated
    And the horizontal alignment option "<horizontal>" is selected and confirmed
    Then the contents in the cell should be horizontally aligned
    When steps are repeated several times with different horizontal options
    Then the behavior should be consistent
    When a cell range covering the modified cell is selected
    Then the cells are selected
    And the horizontal alignment field should be blank when multiple horizontal alignments exist in the range
    When the horizontal alignment option "<horizontal>" is selected and confirmed
    Then the contents in all cells in the selected range should be horizontally aligned
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is re-opened
    Then the applied horizontal alignments should be saved properly

    Examples:
      | horizontal |
      | left       |
      | center     |
      | right      |
      | justify    |

  Scenario Outline: Apply and verify text direction
    Given Enable for complex texts layout is checked in the language settings
    And texts are entered into a cell
    And the cell is selected
    When the Text and Cell Properties dialog is opened and the Alignment tab is activated
    And the text direction option "<text_direction>" is selected and confirmed
    Then the specific text direction should be applied properly
    When steps are repeated several times with different text direction options
    Then the behavior should be consistent
    When a cell range covering the modified cell is selected
    Then the cells are selected
    And the text direction field should be blank when multiple directions exist in the range
    When the text direction option "<text_direction>" is selected and confirmed
    Then the specific text direction should be applied to contents in all selected cells
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is re-opened
    Then the file should be saved properly

    Examples:
      | text_direction |
      | left-to-right  |
      | right-to-left  |
