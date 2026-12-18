# Cluster: 134
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 134

# Source: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
    Scenario: AOOTest-252 Graphic bullet-Export-Option-Alignment-Baseline
        Given Create a new writer document, and create several paragraphs, apply bullets from toolbar "Bullets On/Off" for these paragraphs. Then use promote from toolbar to set these paragraphs at different level(at least have 4 levels)
        Then The document ,paragraphs, bullets can be successfully created
        When Select paragraghs at different level, change their default bullets to different graphic bullets from right-click->Numbering/Bullets... and switch to graphic tab.
        Then Different graphic bullets are correctly applied to paragraphs at different level
        When Go to one paragraph at level 2, insert a new paragraph between two paragraphs which have level 2 graphic bullets.
        Then bullet will be added automatically beyond this text
        When Select level 3 graphic bullet and modify it to other format graphic bullet
        Then can modify it successfully
        When select level 4 graphic bullet and delete it
        Then can delete successfully
        When Promote 2 times on level 2 graphic bullet from toolbar 'Promote' Demote 2 times on level 4 graphic bullet from toolbar 'Demote'
        Then level 2 graphic bullets will be same with level 4 graphic bullets. level 4 graphic bullets will be same with level 2 graphic bullets.
        When undo all previous steps.then redo all previous steps
        Then undo\redo ok
        When Save the sample file to *.odt format then reload then save to *.doc format, then reload again
        Then Both the two formats can be opened and all graphic bullet display well.
        When close the sample file and reopen it with MS word 2003
        Then can reopen it and all graphic bullet display well.

# Source: AOOTest-249_Graphic_bullet-Export-default.html
    Scenario: AOOTest-249 Graphic bullet-Export-default
        Given Create a new writer document, and create several paragraphs, apply bullets from toolbar "Bullets On/Off" for these paragraphs. Then use promote from toolbar to set these paragraphs at different level.
        Then The document ,paragraphs, bullets can be successfully created
        When Select paragraghs at different level, change their default bullets to different graphic bullets from right-click->Numbering/Bullets... and switch to graphic tab.
        Then Different graphic bullets are correctly applied to paragraphs at different level
        When Insert some text between two paragraphs which have graphic bullets.
        Then Graphic bullet will be added automatically beyond this text
        When Select some default graphic bullet and modify it to other format graphic bullet
        Then can modify it successfully
        When select some default graphic bullet and delete it
        Then can delete successfully
        When undo all previous steps.then redo all previous steps
        Then undo\redo ok
        When save the sample file to *.odt format then reload then save to *.doc format, then reload again
        Then Both the two formats can be opened and all graphic bullet display well.
        When close the sample file and reopen it with MS word 2003
        Then can reopen it and all graphic bullet display well.
