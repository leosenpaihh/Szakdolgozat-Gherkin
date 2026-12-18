# Csoport: 134
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html

Feature: Export Graphic Bullets to MS Word 2003 Format

  Scenario: Export AOO text document containing graphic bullets
    Given I create a new writer document
    And I create several paragraphs and apply bullets from toolbar "Bullets On/Off"
    And I promote these paragraphs to different levels
    Then the document, paragraphs, bullets can be successfully created
    When I select paragraphs at different levels and change their default bullets to different graphic bullets
    Then different graphic bullets are correctly applied to paragraphs at different levels
    When I go to a paragraph at level 2 and insert a new paragraph between two paragraphs with level 2 graphic bullets
    Then a bullet will be added automatically beyond this text
    When I select a level 3 graphic bullet and modify it to another format graphic bullet
    Then I can modify it successfully
    When I select a level 4 graphic bullet and delete it
    Then I can delete it successfully
    When I promote 2 times on a level 2 graphic bullet and demote 2 times on a level 4 graphic bullet
    Then level 2 graphic bullets will be the same as level 4 graphic bullets
    And level 4 graphic bullets will be the same as level 2 graphic bullets
    When I undo all previous steps and then redo all previous steps
    Then undo/redo is ok
    When I save the sample file to *.odt format then reload and save to *.doc format, then reload again
    Then both formats can be opened and all graphic bullets display well
    When I close the sample file and reopen it with MS Word 2003
    Then I can reopen it and all graphic bullets display well

  Scenario: Export Symphony document containing graphic bullets
    Given I create a new writer document
    And I create several paragraphs and apply bullets from toolbar "Bullets On/Off"
    And I promote these paragraphs to different levels
    Then the document, paragraphs, bullets can be successfully created
    When I select paragraphs at different levels and change their default bullets to different graphic bullets
    Then different graphic bullets are correctly applied to paragraphs at different levels
    When I insert some text between two paragraphs which have graphic bullets
    Then a graphic bullet will be added automatically beyond this text
    When I select some default graphic bullet and modify it to another format graphic bullet
    Then I can modify it successfully
    When I select some default graphic bullet and delete it
    Then I can delete it successfully
    When I undo all previous steps and then redo all previous steps
    Then undo/redo is ok
    When I save the sample file to *.odt format then reload and save to *.doc format, then reload again
    Then both formats can be opened and all graphic bullets display well
    When I close the sample file and reopen it with MS Word 2003
    Then I can reopen it and all graphic bullets display well
