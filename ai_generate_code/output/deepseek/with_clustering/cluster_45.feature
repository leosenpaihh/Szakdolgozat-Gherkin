# Cluster: 45
# AI: DEEPSEEK
# Tesztesetek száma: 4

Feature: Text and Cell Properties

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Apply and verify alignment reference edge
    Given texts are input into a cell and the cell is selected
    When the Format Cells dialog is opened and the Alignment tab page is activated
    And an option of reference edge "<reference_edge>" is selected and OK is clicked
    Then the specific reference edge option is applied
    When text degrees are changed via sidebar or dialog
    Then texts are rotated properly
    When steps 5 and 6 are repeated several times with different reference edge options
    Then texts are rotated properly each time
    When a cell range covering the mentioned cell is selected
    Then cells are selected
    And the reference edge in the Text and Cell Properties dialog is checked
    Then none option is selected if there are more than one reference edge options in the selected range
    When an option of reference edge "<reference_edge>" is selected and OK is clicked
    Then the specific reference edge option is applied
    When undo is performed several times and redo several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is re-opened and checked
    Then the file is saved properly
    Examples:
      | reference_edge |
      | Top            |
      | Bottom         |
      | Left           |
      | Right          |

  Scenario Outline: Apply and verify font effects strikethrough
    Given data is input into a cell and the cell is selected
    When the Format Cells dialog is opened and the Font Effects tab page is activated
    And an option from the strikethrough list "<strikethrough>" is selected and OK is clicked
    Then the preview in the preview field updates and strikethrough is applied properly
    When steps 3 and 4 are repeated several times with different strikethroughs
    Then the preview updates and strikethrough is applied properly each time
    When a cell range covering the mentioned cell is selected
    Then cells are selected
    And the strikethrough in the Text and Cell Properties dialog is checked
    Then strikethrough is blank if there are more than one strikethroughs in the selected range
    When a strikethrough "<strikethrough>" is selected and OK is clicked
    Then the preview updates and strikethrough is applied to all selected cells
    When undo is performed several times and redo several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is re-opened and checked
    Then the applied strikethrough is saved properly
    Examples:
      | strikethrough |
      | Single        |
      | Double        |

  Scenario Outline: Apply and verify horizontal alignment
    Given texts are input into a cell and the cell is selected
    When the Text and Cell Properties dialog is opened and the Alignment tab page is activated
    And an option from the Horizontal list "<horizontal>" is selected and OK is clicked
    Then the contents in the cell are horizontally aligned
    When steps 3 and 4 are repeated several times with different horizontal options
    Then the contents in the cell are horizontally aligned each time
    When a cell range covering the mentioned cell is selected
    Then cells are selected
    And the horizontal alignment in the Text and Cell Properties dialog is checked
    Then horizontal alignment is blank if there are more than one horizontal alignments in the selected range
    When an option from the Horizontal list "<horizontal>" is selected and OK is clicked
    Then the contents in all cells in the selected range are horizontally aligned
    When undo is performed several times and redo several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is re-opened and checked
    Then the applied horizontal alignments are saved properly
    Examples:
      | horizontal |
      | Left       |
      | Center     |
      | Right      |

  Scenario Outline: Apply and verify text direction
    Given the 'Enable for complex texts layout (CTL)' option is checked in the Language Settings
    And texts are input into a cell and the cell is selected
    When the Text and Cell Properties dialog is opened and the Alignment tab page is activated
    And an option from the Text direction list "<text_direction>" is selected and OK is clicked
    Then the specific text direction is applied properly
    When steps 2 to 4 are repeated several times with different options
    Then the specific text direction is applied properly each time
    When a cell range covering the mentioned cell is selected
    Then cells are selected
    And the Text direction in the Text and Cell Properties dialog is checked
    Then text direction is blank if there are more than one direction options in the selected range
    When an option from the Text direction "<text_direction>" is selected and OK is clicked
    Then the specific text direction is applied properly to contents in all selected cells
    When undo is performed several times and redo several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is re-opened and checked
    Then the file is saved properly
    Examples:
      | text_direction |
      | Left-to-right  |
      | Right-to-left  |