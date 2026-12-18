# Cluster: 137
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 137
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-281_Extend_Text__Cell_Properties_Font_CTL_font_Font_size.html
Feature: Extend Text Cell Properties Font CTL font Font size

  Background:
    Given AOO is installed under a locale
    And AOO is launched
    And 'Show UI elements for Bi-Directional writing' is checked in 'Tools -> Options -> Language Settings -> Languages'

  Scenario: Verify CTL and Western font properties in cells
    Given a new spreadsheet is created
    And the user inputs Western and CTL characters into a cell
    And the user selects the cell
    And the user opens the 'Format Cells' dialog on the 'Font' tab
    When the user changes the font size of the Western text font and clicks OK
    Then only the Western characters are changed
    And the user opens the 'Format Cells' dialog on the 'Font' tab
    When the user changes the font size of the CTL font and clicks OK
    Then only the CTL characters are changed
    And the user opens the 'Format Cells' dialog on the 'Font' tab
    When the user changes the font size of both Western and CTL fonts and clicks OK
    Then the properties of Western and CTL characters are applied respectively
    And the user performs undo and redo operations
    Then undo and redo perform properly
    And the file is saved and closed
    When the file is re-opened
    Then the applied font properties are saved properly

