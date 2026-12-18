# Csoport: 71
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1784_Animation-Emphasis-Basic-Bold_Flash_Effect.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Animation and Contents Deletion Verification

  Background:
    Given the user has an apache.org account
    And the sample document "FFCMS2007FFCSD_Animation_30.pptx" is available
    And the user is using MS PowerPoint 2007
    And the application AOO is installed

  Scenario: Verify Bold Flash Basic Emphasis Animation Effect in AOO
    When the user opens the sample document in MS PowerPoint 2007
    Then the user plays the presentation
    And the user sees the animation effect
    When the user opens the same document in AOO
    Then it can be opened successfully
    When the user plays the presentation in AOO
    Then it displays the same animation effect as in MS PowerPoint

  Scenario: Verify Delete Contents works properly for normal contents
    Given the user creates a new spreadsheet
    Then the spreadsheet is created
    When the user inputs various contents into some cells
    Then the contents should be input properly
    When the user creates cell comments for some of the cells
    Then the cell comments should be created properly
    When the user changes text and cell properties for some of the cells
    Then the properties should be changed properly
    When the user selects all cells mentioned
    Then the cells are selected
    When the user deletes contents of the selected cells
    Then the contents in selected cells should be deleted
    And the cell comments and properties should be kept
    When the user undoes the action
    Then the undo should perform properly
    When the user redoes the action
    Then the redo should perform properly
