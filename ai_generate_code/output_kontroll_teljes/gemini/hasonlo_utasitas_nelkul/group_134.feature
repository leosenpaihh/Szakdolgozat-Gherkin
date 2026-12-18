# Csoport: 134
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html

Feature: Graphic bullet export to MS Word 2003

  Scenario: Export AOO text document containing graphic bullets to MS Word 2003
    Given a new writer document is created
    And multiple paragraphs are created with bullets applied at 4 different levels
    When the default bullets are changed to different graphic bullets via the numbering and bullets menu
    And a new paragraph is inserted between two level 2 paragraphs
    And a level 3 graphic bullet is modified
    And a level 4 graphic bullet is deleted
    And the level 2 graphic bullet is promoted twice and the level 4 graphic bullet is demoted twice
    And all previous steps are undone and then redone
    And the document is saved as .odt, reloaded, saved as .doc, and reloaded again
    Then the document can be opened in MS Word 2003 with all graphic bullets displayed correctly

  Scenario: Export symphony document containing graphic bullets to MS Word 2003
    Given a new writer document is created
    And multiple paragraphs are created with bullets applied at different levels
    When the default bullets are changed to different graphic bullets via the numbering and bullets menu
    And text is inserted between two paragraphs with graphic bullets
    And a default graphic bullet is modified
    And a default graphic bullet is deleted
    And all previous steps are undone and then redone
    And the document is saved as .odt, reloaded, saved as .doc, and reloaded again
    Then the document can be opened in MS Word 2003 with all graphic bullets displayed correctly
