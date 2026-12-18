# Csoport: 66
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Import and manipulation of MS Word 2003 graphic bullets in AOO

  Scenario: Verify complex graphic bullet import and modification
    Given I launch AOO
    And I open the sample file "AOOTest-244_Graphic_Bullet-complext.html"
    Then I can open the sample file
    When I go to page 8
    Then the complex graphic bullet should look the same as in MS Office 2003
    When I select some graphic bullet and modify it to another format
    Then the bullet will be modified correctly
    When I select one graphic bullet and delete it
    Then I can delete successfully
    When I insert text between two lines having different graphic bullets
    Then a bullet will be added automatically
    When I increase and decrease the indent of complex bullets multiple times
    Then the indent is increased and decreased correctly
    When I undo all previous steps
    And I redo all previous steps
    Then the undo and redo functions work correctly
    When I save the sample file in doc format and reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly
    When I save the sample file in odt format and reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly

Feature: Create Table of Contents from Outline

  Scenario: Create and edit Table of Contents using Outline settings
    Given I create a new Text Document
    When I input 3 paragraphs
    And I apply Heading 1, Heading 2, and Heading 3 styles to them
    And I select menu Insert, Indexes and Tables, Indexes and Tables
    Then the Indexes and Tables dialog pops up
    When I uncheck Outline and click OK
    Then the TOC is inserted
    And the 3 paragraphs are not in the TOC
    When I edit the TOC to reopen the Indexes and Tables dialog
    And I check on Outline and click OK
    Then the TOC is inserted
    And the 3 paragraphs are in the TOC
