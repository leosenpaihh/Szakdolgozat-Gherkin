# Csoport: 176
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html

Feature: Text and Cell Properties - Font Effects

  Background:
    Given a new spreadsheet is created

  Scenario: Verify overline color in font effects
    Given I input text into a cell and select it
    When I enter the Format Cells dialog and activate the Font Effects tab
    Then the overline color should be disabled when overlining is (Without) or blank
    When I select an option from the overlining list
    Then the overline color should be enabled and Automatic should be selected by default
    When I select a color from the overline color list and click OK
    Then the preview field updates and the overline color is applied
    When I repeat selecting different overline colors
    Then the overline color is applied properly
    When I select a cell range covering the cell
    And I check the overline color in the Text and Cell Properties dialog
    Then the overline color should be disabled when overlining is (Without) or blank
    When I select an option from the overlining list
    Then the overline color should be enabled and Automatic should be selected by default
    When I select a color from the overline color list and click OK
    Then the overline color is applied properly
    When I perform undo and redo multiple times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the applied overline colors should be saved properly

  Scenario: Verify individual words effect for overlining, strikethrough, and underlining
    Given I input words into a cell and select the cell
    When I enter the Format Cells dialog and activate the Effects tab
    Then the Individual words checkbox should be enabled only when Overlining, Strikethrough, or Underlining is set to a value other than (Without) or blank
    When I select an option for overlining, strikethrough, or underlining
    And I check Individual words and click OK
    Then the preview updates and the effect is applied to individual words
    When I repeat the process with different effect options
    Then the effects are applied properly
    When I select a cell range covering the cell
    And I check the Text and Cell Properties dialog
    Then the Individual words checkbox should be enabled only when an effect is selected
    When I select an effect and check Individual words and click OK
    Then the effect is applied to all selected cells with Individual words enabled
    When I perform undo and redo multiple times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the applied effects with individual words should be saved properly
