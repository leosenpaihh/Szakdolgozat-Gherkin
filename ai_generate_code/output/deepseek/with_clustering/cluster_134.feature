# Cluster: 134
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Graphic bullets export to MS Word 2003 format

  Scenario: Export a text document with graphic bullets at multiple levels to MS Word 2003 format
    Given a new writer document with several paragraphs
    When bullets are applied to the paragraphs from the toolbar
    And the paragraphs are promoted to at least 4 different levels
    Then the document, paragraphs, and bullets are successfully created
    When paragraphs at different levels are selected and their default bullets are changed to different graphic bullets via right-click Numbering/Bullets graphic tab
    Then different graphic bullets are correctly applied to paragraphs at different levels
    When a new paragraph is inserted between two paragraphs that have level 2 graphic bullets
    Then a bullet is added automatically beyond the text
    When a level 3 graphic bullet is selected and modified to another format graphic bullet
    Then the graphic bullet can be modified successfully
    When a level 4 graphic bullet is selected and deleted
    Then the graphic bullet can be deleted successfully
    When Promote is applied 2 times on a level 2 graphic bullet from the toolbar
    And Demote is applied 2 times on a level 4 graphic bullet from the toolbar
    Then the level 2 graphic bullets match the level 4 graphic bullets and the level 4 graphic bullets match the level 2 graphic bullets
    When all previous steps are undone and then redone
    Then undo and redo operations succeed
    When the sample file is saved to .odt format, reloaded, saved to .doc format, and reloaded again
    Then both formats can be opened and all graphic bullets display well
    When the sample file is closed and reopened with MS Word 2003
    Then it can be reopened and all graphic bullets display well

  Scenario: Export a symphony document with default graphic bullets to MS Word 2003 format
    Given a new writer document with several paragraphs
    When bullets are applied to the paragraphs from the toolbar
    And the paragraphs are promoted to different levels
    Then the document, paragraphs, and bullets are successfully created
    When paragraphs at different levels are selected and their default bullets are changed to different graphic bullets via right-click Numbering/Bullets graphic tab
    Then different graphic bullets are correctly applied to paragraphs at different levels
    When text is inserted between two paragraphs that have graphic bullets
    Then a graphic bullet is added automatically beyond the text
    When a default graphic bullet is selected and modified to another format graphic bullet
    Then the graphic bullet can be modified successfully
    When a default graphic bullet is selected and deleted
    Then the graphic bullet can be deleted successfully
    When all previous steps are undone and then redone
    Then undo and redo operations succeed
    When the sample file is saved to .odt format, reloaded, saved to .doc format, and reloaded again
    Then both formats can be opened and all graphic bullets display well
    When the sample file is closed and reopened with MS Word 2003
    Then it can be reopened and all graphic bullets display well