# Cluster: 134
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
Feature: Graphic bullet export option alignment baseline

  Scenario: Export AOO text document with graphic bullets to MS Word 2003
    Given a new writer document
    When I create several paragraphs and apply bullets using the Bullets On/Off toolbar
    And I use promote to set paragraphs at 4 different levels
    Then the document, paragraphs, and bullets are successfully created
    When I select paragraphs at different levels
    And I change their default bullets to different graphic bullets via Numbering/Bullets and the graphic tab
    Then different graphic bullets are correctly applied to paragraphs at different levels
    When I insert a new paragraph between two paragraphs with level 2 graphic bullets
    Then a bullet is added automatically to the new paragraph
    When I modify a level 3 graphic bullet to a different graphic bullet format
    Then the graphic bullet is modified successfully
    When I delete a level 4 graphic bullet
    Then the level 4 graphic bullet is deleted successfully
    When I promote a level 2 graphic bullet twice
    And I demote a level 4 graphic bullet twice
    Then the level 2 graphic bullets match the level 4 graphic bullets
    And the level 4 graphic bullets match the level 2 graphic bullets
    When I undo all previous steps
    And I redo all previous steps
    Then the undo and redo operations are successful
    When I save the file to ODT format
    And I reload the file
    And I save the file to DOC format
    And I reload the file again
    Then both formats are opened and graphic bullets display correctly
    When I close the file and reopen it with MS Word 2003
    Then the file reopens and all graphic bullets display correctly

# Source: AOOTest-249_Graphic_bullet-Export-default.html
Feature: Export Symphony document with graphic bullets to MS Word 2003

Scenario: Export document containing graphic bullets to MS Word 2003 format
  Given a new writer document
  And several paragraphs created
  And bullets applied from the Bullets On/Off toolbar
  And these paragraphs set to different levels using the promote toolbar
  Then the document, paragraphs, and bullets are successfully created

  When I select paragraphs at different levels
  And change their default bullets to different graphic bullets via the Numbering/Bullets graphic tab
  Then different graphic bullets are correctly applied to the paragraphs

  When I insert text between two paragraphs with graphic bullets
  Then a graphic bullet is added automatically

  When I modify a graphic bullet format
  Then the graphic bullet is modified successfully

  When I delete a graphic bullet
  Then the graphic bullet is deleted successfully

  When I undo all previous steps
  And I redo all previous steps
  Then the undo and redo operations are successful

  When I save the file as ODT format
  And I reload the file
  And I save the file as DOC format
  And I reload the file
  Then both formats open and all graphic bullets display correctly

  When I close the file
  And I reopen it with MS Word 2003
  Then the file opens and all graphic bullets display correctly

