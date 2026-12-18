# Cluster: 137
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 137
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-281_Extend_Text__Cell_Properties_Font_CTL_font_Font_size.html
Feature: Verify text cell properties can be applied/modified properly for CTL font properties

  Background:
    Given AOO is installed under certain locale
    When I launch AOO
    And I check on 'Show UI elements for Bi-Directional writing' in 'Tools -> Options -> Language Settings -> Languages'

  Scenario: Modify font size in cell properties
    Given I create a new spreadsheet
    Then a new spreadsheet is created
    When I input texts (including CTL characters and Western characters) into a cell
    And I select the cell
    And I enter 'Format Cells' dialog then activate Font tab page
    And I change font size of Western text font
    And I click OK button
    Then only Western characters are changed
    When I enter 'Format Cells' dialog and change font size of CTL font
    And I click OK button
    Then only CTL characters are changed
    When I repeat steps 3 to 5 several times and try different font properties
    Then the results should be the same
    When I enter 'Format Cells' dialog and change font size of Western text font and CTL font
    And I click OK button
    Then properties of Western characters and CTL characters are applied respectively
    When I undo several times
    And I redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then applied font properties should be saved properly

