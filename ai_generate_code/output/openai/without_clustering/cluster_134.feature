# Cluster: 134
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
Feature: Export AOO text document with graphic bullets to MS Word 2003 format

  Background: 
    Given a new writer document is created
    And several paragraphs are created with graphic bullets applied from the "Bullets On/Off" toolbar

  Scenario: Exporting AOO document with graphic bullets
    When paragraphs at different levels are created
    Then the document, paragraphs, and bullets can be successfully created

    When different graphic bullets are applied to paragraphs at different levels
    Then different graphic bullets are correctly applied to paragraphs at different levels

    When a new paragraph is inserted between two level 2 graphic bullet paragraphs
    Then a bullet will be added automatically beyond this text

    When level 3 graphic bullet is modified to a different format graphic bullet
    Then it can be modified successfully

    When level 4 graphic bullet is deleted
    Then it can delete successfully

    When level 2 graphic bullet is promoted 2 times and level 4 graphic bullet is demoted 2 times using the toolbar
    Then level 2 graphic bullets will be the same as level 4 graphic bullets, and vice versa

    When all previous steps are undone and then redone
    Then the undo and redo process should be successful

    When the sample file is saved to *.odt format, reloaded, saved to *.doc format, and reloaded again
    Then both formats can be opened and all graphic bullets display well

    When the sample file is closed and reopened with MS Word 2003
    Then it can be reopened and all graphic bullets display well

# Source: AOOTest-249_Graphic_bullet-Export-default.html
Feature: Export Symphony Document with Graphic Bullets to MS Word 2003

  Background:
    Given a new writer document is created
    And several paragraphs with bullets are created using the "Bullets On/Off" toolbar
    And paragraphs are promoted to different levels

  Scenario: Creating paragraphs and applying bullets
    When paragraphs are created with bullets from the toolbar
    Then the document, paragraphs, and bullets can be successfully created

  Scenario: Changing graphic bullets
    When paragraphs at different levels have their default bullets changed to different graphic bullets
    Then different graphic bullets are correctly applied to paragraphs at different levels

  Scenario: Inserting text between paragraphs
    When text is inserted between two paragraphs with graphic bullets
    Then a graphic bullet will be added automatically beyond this text

  Scenario: Modifying graphic bullets
    When a default graphic bullet is selected and modified to another format of graphic bullet
    Then the modification is successful

  Scenario: Deleting graphic bullets
    When a default graphic bullet is selected and deleted
    Then the deletion is successful

  Scenario: Undoing and redoing actions
    When all previous steps are undone and then redone
    Then the undo/redo process is successful

  Scenario: Saving and reloading in different formats
    When the sample file is saved to *.odt format, reloaded, saved to *.doc format, and reloaded again
    Then both formats can be opened and all graphic bullets display well

  Scenario: Reopening file in MS Word 2003
    When the sample file is closed and reopened with MS Word 2003
    Then the file can be reopened and all graphic bullets display well

