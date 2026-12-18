# Cluster: 134
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
Feature: Graphic bullet export option alignment baseline

  Scenario: Create document with graphic bullets at multiple levels
    Given a new writer document is created
    When several paragraphs are created and bullets are applied using the Bullets On/Off toolbar
    And promote is used to set the paragraphs at different levels with at least 4 levels
    Then the document, paragraphs, and bullets can be successfully created

  Scenario: Change default bullets to graphic bullets
    Given paragraphs at different levels are selected
    When the default bullets are changed to different graphic bullets from right-click Numbering/Bullets and the graphic tab is selected
    Then different graphic bullets are correctly applied to paragraphs at different levels

  Scenario: Insert new paragraph between level 2 graphic bullet paragraphs
    Given a paragraph at level 2 exists
    When a new paragraph is inserted between two paragraphs that have level 2 graphic bullets
    Then a bullet will be added automatically beyond this text

  Scenario: Modify level 3 graphic bullet to another format
    Given a level 3 graphic bullet is selected
    When it is modified to another format graphic bullet
    Then it can be modified successfully

  Scenario: Delete level 4 graphic bullet
    Given a level 4 graphic bullet is selected
    When it is deleted
    Then it can be deleted successfully

  Scenario: Promote and demote graphic bullets
    Given level 2 and level 4 graphic bullets exist
    When promote is applied 2 times on the level 2 graphic bullet from the Promote toolbar
    And demote is applied 2 times on the level 4 graphic bullet from the Demote toolbar
    Then level 2 graphic bullets will be the same as level 4 graphic bullets
    And level 4 graphic bullets will be the same as level 2 graphic bullets

  Scenario: Undo and redo previous steps
    Given previous steps have been performed
    When all previous steps are undone and then redone
    Then undo and redo work correctly

  Scenario: Save and reload in odt and doc formats
    Given the sample file exists
    When the sample file is saved to odt format then reloaded then saved to doc format then reloaded again
    Then both formats can be opened and all graphic bullets display well

  Scenario: Reopen file with MS Word 2003
    Given the sample file is closed
    When the sample file is reopened with MS Word 2003
    Then it can be reopened and all graphic bullets display well

# Source: AOOTest-249_Graphic_bullet-Export-default.html
Feature: Graphic bullet export to MS Word 2003 format
  Scenario: Export symphony document containing graphic bullets to MS Word 2003 format
    Given Create a new writer document, and create several paragraphs, apply bullets from toolbar "Bullets On/Off" for these paragraphs. Then use promote from toolbar to set these paragraphs at different level.
    Then The document, paragraphs, bullets can be successfully created
    When Select paragraphs at different level, change their default bullets to different graphic bullets from right-click->Numbering/Bullets... and switch to graphic tab.
    Then Different graphic bullets are correctly applied to paragraphs at different level
    When Insert some text between two paragraphs which have graphic bullets.
    Then Graphic bullet will be added automatically beyond this text
    When Select some default graphic bullet and modify it to other format graphic bullet
    Then can modify it successfully
    When Select some default graphic bullet and delete it
    Then can delete successfully
    When Undo all previous steps. Then redo all previous steps
    Then undo\redo ok
    When Save the sample file to *.odt format then reload then save to *.doc format, then reload again
    Then Both the two formats can be opened and all graphic bullet display well.
    When Close the sample file and reopen it with MS word 2003
    Then can reopen it and all graphic bullet display well.

