# Csoport: 134
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html

Feature: Graphic bullet export

  Scenario Outline: Export graphic bullets from writer document to MS Word 2003 format
    Given a new writer document with several paragraphs having bullets applied from the toolbar "Bullets On/Off"
    And the paragraphs are promoted to different levels using the toolbar
    When paragraphs at different levels have their default bullets changed to different graphic bullets via right-click Numbering/Bullets graphic tab
    Then different graphic bullets are correctly applied to paragraphs at different levels
    When a new paragraph is inserted between two paragraphs with level 2 graphic bullets
    Then a bullet is added automatically beyond this text
    When a level 3 graphic bullet is selected and modified to another format graphic bullet
    Then it can be modified successfully
    When a level 4 graphic bullet is selected and deleted
    Then it can be deleted successfully
    When promote is applied 2 times on a level 2 graphic bullet and demote is applied 2 times on a level 4 graphic bullet
    Then level 2 graphic bullets match level 4 graphic bullets and level 4 graphic bullets match level 2 graphic bullets
    When all previous steps are undone and then redone
    Then undo and redo succeed
    When the sample file is saved to odt format, reloaded, saved to doc format, and reloaded again
    Then both formats can be opened and all graphic bullets display correctly
    When the sample file is closed and reopened with MS Word 2003
    Then it can be reopened and all graphic bullets display correctly

  Scenario Outline: Export default graphic bullets from writer document to MS Word 2003 format
    Given a new writer document with several paragraphs having bullets applied from the toolbar "Bullets On/Off"
    And the paragraphs are promoted to different levels using the toolbar
    When paragraphs at different levels have their default bullets changed to different graphic bullets via right-click Numbering/Bullets graphic tab
    Then different graphic bullets are correctly applied to paragraphs at different levels
    When some text is inserted between two paragraphs with graphic bullets
    Then a graphic bullet is added automatically beyond this text
    When some default graphic bullet is selected and modified to another format graphic bullet
    Then it can be modified successfully
    When some default graphic bullet is selected and deleted
    Then it can be deleted successfully
    When all previous steps are undone and then redone
    Then undo and redo succeed
    When the sample file is saved to odt format, reloaded, saved to doc format, and reloaded again
    Then both formats can be opened and all graphic bullets display correctly
    When the sample file is closed and reopened with MS Word 2003
    Then it can be reopened and all graphic bullets display correctly
