# Cluster: 176
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
Feature: Extend Text Cell Properties Effects Overline color

  Background:
    Given a new spreadsheet is created

  Scenario: Verify overline color application in cell properties
    Given input texts into a cell and select the cell
    When I enter Format Cells dialog and activate Font Effects tab page
    Then overline color is disabled when overlining is (Without) or blank
    When I select an option from overlining list
    Then overline color is enabled and Automatic is selected by default
    When I select a color from overline color list and click OK button
    Then preview in preview field should update and overline color is applied properly
    When I repeat selecting different overline colors and clicking OK
    Then overline colors are applied properly
    When I select a cell range covering the cell
    Then overline color is disabled when overlining is (Without) or blank
    When I select an option from overlining list
    Then overline color is enabled and Automatic is selected by default
    When I select a color from overline color list and click OK button
    Then preview in preview field should update and overline color is applied properly
    When I perform undo and redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I re-open the file
    Then applied overline colors are saved properly

# Source: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html
Feature: Extend Text Cell Properties Effects Individual words

Background:
Given a new spreadsheet is created

Scenario: Verify individual words effect in cell properties
Given I input some words into a cell and select the cell
When I enter the Format Cells dialog and activate the Effects tab
Then the Individual words check box is enabled when any of Overlining, Strikethrough, or Underlining is not blank or (Without)
And the Individual words check box is disabled otherwise
When I select an option from overlining, strikethrough, or underlining list
And I check on Individual words
And I click the OK button
Then the preview field updates
And Overline, Strikethrough, or Underline is properly applied with individual words on

Scenario Outline: Verify individual words effect with different options
When I select "<Overline>" overlining, "<Strikethrough>" strikethrough, and "<Underline>" underlining options
And I check on Individual words
And I click the OK button
Then the preview field updates
And the selected effects are properly applied with individual words on

Examples:
| Overline | Strikethrough | Underline |
| Single | Double | Single |
| Bold | Single | Double |

Scenario: Verify individual words effect on a cell range
Given I select a cell range covering the previously edited cell
When I open the Text and Cell Properties dialog
Then the Individual words check box is enabled when any of Overlining, Strikethrough, or Underlining is not blank or (Without)
When I select an option from overlining, strikethrough, or underlining list
And I check on Individual words
And I click the OK button
Then the preview field updates
And the selected effects are properly applied to all selected cells with individual words on

Scenario: Verify undo and redo functionality for individual words effect
Given the effects are applied
When I undo several times
Then undo should perform properly
When I redo several times
Then redo should perform properly

Scenario: Verify file persistence of individual words effect
Given the effects are applied with individual words on
When I save and close the file
And I re-open the file
Then the applied overline, strikethrough, or underline with individual words on should be saved properly

