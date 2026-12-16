# Cluster: 45
# AI: GEMINI
# Tesztesetek száma: 4

# Source: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
Feature: Extend Text Cell Properties Alignment Reference Edge

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify text cell properties alignment reference edge modification
    Given I input texts into a cell and select the cell
    And I enter the Format Cells dialog and activate the Alignment tab page
    When I select an option of reference edge and click OK
    Then the specific option should be applied
    When I change text degrees via sidebar or dialog
    Then texts should be rotated properly
    Examples:
      | reference_edge_option |
      | Top                   |
      | Center                |
      | Bottom                |

  Scenario: Verify reference edge behavior with cell ranges
    Given I select a cell range covering multiple cells with different reference edge options
    When I check degrees in the Text and Cell Properties dialog
    Then the none option should be selected
    When I select an option of reference edge and click OK
    Then the specific option should be applied

  Scenario: Verify undo and redo functionality for reference edge
    Given I have modified the reference edge
    When I undo several times
    Then the actions should be reverted properly
    When I redo several times
    Then the actions should be applied properly

  Scenario: Verify file persistence for reference edge settings
    Given I have modified the reference edge
    When I save and close the file
    And I re-open the file
    Then the file should be saved and reflect the changes properly

# Source: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
Feature: Extend Text Cell Properties Effects Strikethrough

Scenario: Verify that strikethrough text cell properties can be applied and modified
Given a new spreadsheet is created
And data is input into a cell
When the cell is selected
And the Format Cells dialog is opened to the Font Effects tab page
And a strikethrough option is selected
Then the preview field updates
And the strikethrough is applied properly upon clicking OK
When the steps are repeated with different strikethrough options
Then the strikethrough is applied properly
When a cell range covering the cell is selected
And the Text and Cell Properties dialog is opened
Then the strikethrough field is blank if multiple strikethroughs exist in the range
When a strikethrough is selected and the OK button is clicked
Then the strikethrough is applied to all selected cells
When undo is performed several times
And redo is performed several times
Then the actions are performed properly
When the file is saved and closed
And the file is re-opened
Then the applied strikethrough is saved properly

# Source: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
Feature: Extend Text Cell Properties Alignment Horizontal

  Background:
    Given a new spreadsheet is created

  Scenario: Verify horizontal alignment settings in cell properties
    Given the user inputs text into a cell and selects it
    When the user enters the Text and Cell Properties dialog and selects the Alignment tab
    And the user selects a horizontal alignment option and clicks OK
    Then the contents in the cell are horizontally aligned

  Scenario Outline: Verify different horizontal alignment options
    When the user enters the Text and Cell Properties dialog and selects the Alignment tab
    And the user selects a horizontal alignment option "<option>" and clicks OK
    Then the contents in the cell are horizontally aligned based on "<option>"

    Examples:
      | option |
      | Left   |
      | Center |
      | Right  |

  Scenario: Verify horizontal alignment in a cell range
    Given the user selects a cell range covering multiple cells with different horizontal alignments
    When the user enters the Text and Cell Properties dialog and selects the Alignment tab
    Then the horizontal alignment field is blank
    When the user selects a horizontal alignment option and clicks OK
    Then contents in all cells in the selected range are horizontally aligned

  Scenario: Verify undo, redo, and persistence of horizontal alignment
    Given the user has applied horizontal alignments to cells
    When the user performs undo several times
    And the user performs redo several times
    Then undo and redo perform properly
    When the user saves and closes the file
    And the user re-opens the file
    Then applied horizontal alignments are saved properly

# Source: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html
Feature: Extend Text Cell Properties Alignment Text Direction

  Background:
    Given AOO is installed under a supported locale
    And AOO is launched
    And 'Enable for complex texts layout (CTL)' is checked in 'Tools - Options - Language Settings - Languages'

  Scenario Outline: Verify text direction application in Cell Properties
    Given a new spreadsheet is created
    And text is input into a cell
    And the cell is selected
    And the Text and Cell Properties dialog is opened to the Alignment tab
    When an option is selected from the Text direction list
    And the OK button is clicked
    Then the specific text direction should be applied properly to the cell

    Examples:
      | Option |
      | Left-to-right |
      | Right-to-left |
      | Context |

  Scenario: Verify text direction behavior with multiple selections
    Given a spreadsheet with different text directions applied to specific cells
    When a cell range covering multiple cells with different directions is selected
    And the Text and Cell Properties dialog is opened to the Alignment tab
    Then the Text direction should appear blank
    When a new option is selected from the Text direction list
    And the OK button is clicked
    Then the specific text direction should be applied properly to contents in all selected cells

  Scenario: Verify Undo and Redo functionality for text direction
    Given a cell has a specific text direction applied
    When the user performs undo and redo operations
    Then undo and redo should perform properly
    And the file is saved and closed
    And upon re-opening the file the text direction should remain as saved

