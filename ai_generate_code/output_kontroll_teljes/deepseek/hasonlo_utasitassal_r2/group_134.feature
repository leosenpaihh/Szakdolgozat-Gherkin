# Csoport: 134
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html

Feature: Graphic bullets export to MS Word 2003 format

  Scenario: Export graphic bullets with baseline alignment option
    Given a new writer document is created
    When several paragraphs are created and bullets are applied from the "Bullets On/Off" toolbar
    And promote is used from the toolbar to set these paragraphs at different levels with at least 4 levels
    Then the document, paragraphs, and bullets are successfully created
    When paragraphs at different levels are selected and their default bullets are changed to different graphic bullets from right-click->Numbering/Bullets graphic tab
    Then different graphic bullets are correctly applied to paragraphs at different levels
    When a new paragraph is inserted between two paragraphs that have level 2 graphic bullets
    Then a bullet is added automatically beyond this text
    When the level 3 graphic bullet is selected and modified to another format graphic bullet
    Then it can be modified successfully
    When the level 4 graphic bullet is selected and deleted
    Then it can be deleted successfully
    When promote is applied 2 times on the level 2 graphic bullet and demote is applied 2 times on the level 4 graphic bullet from the toolbar
    Then the level 2 graphic bullets are the same as the level 4 graphic bullets
    And the level 4 graphic bullets are the same as the level 2 graphic bullets
    When all previous steps are undone and then redone
    Then undo and redo succeed
    When the sample file is saved to *.odt format, reloaded, saved to *.doc format, and reloaded again
    Then both formats can be opened and all graphic bullets display well
    When the sample file is closed and reopened with MS Word 2003
    Then it can be reopened and all graphic bullets display well

  Scenario: Export graphic bullets with default option
    Given a new writer document is created
    When several paragraphs are created and bullets are applied from the "Bullets On/Off" toolbar
    And promote is used from the toolbar to set these paragraphs at different levels
    Then the document, paragraphs, and bullets are successfully created
    When paragraphs at different levels are selected and their default bullets are changed to different graphic bullets from right-click->Numbering/Bullets graphic tab
    Then different graphic bullets are correctly applied to paragraphs at different levels
    When some text is inserted between two paragraphs that have graphic bullets
    Then a graphic bullet is added automatically beyond this text
    When some default graphic bullet is selected and modified to another format graphic bullet
    Then it can be modified successfully
    When some default graphic bullet is selected and deleted
    Then it can be deleted successfully
    When all previous steps are undone and then redone
    Then undo and redo succeed
    When the sample file is saved to *.odt format, reloaded, saved to *.doc format, and reloaded again
    Then both formats can be opened and all graphic bullets display well
    When the sample file is closed and reopened with MS Word 2003
    Then it can be reopened and all graphic bullets display well
