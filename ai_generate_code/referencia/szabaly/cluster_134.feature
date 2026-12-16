# Cluster: 134
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 134

# Source: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
    Scenario: AOOTest-252 Graphic bullet-Export-Option-Alignment-Baseline
        Given Create a new writer document, and create several paragraphs, apply bullets from toolbar "Bullets On/Off" for these paragraphs. Then use promote from toolbar to set these paragraphs at different level(at least have 4 levels)
        When Select paragraghs at different level, change their default bullets to different graphic bullets from right-click->Numbering/Bullets... and switch to graphic tab.
        When Go to one paragraph at level 2, insert a new paragraph between two paragraphs which have level 2 graphic bullets.
        When Select level 3 graphic bullet and modify it to other format graphic bullet
        When select level 4 graphic bullet and delete it
        When Promote 2 times on level 2 graphic bullet from toolbar 'Promote' Demote 2 times on level 4 graphic bullet from toolbar 'Demote'
        When undo all previous steps.then redo all previous steps
        When Save the sample file to *.odt format then reload then save to *.doc format, then reload again
        When close the sample file and reopen it with MS word 2003
        Then can reopen it and all graphic bullet display well.

# Source: AOOTest-249_Graphic_bullet-Export-default.html
    Scenario: AOOTest-249 Graphic bullet-Export-default
        Given Create a new writer document, and create several paragraphs, apply bullets from toolbar "Bullets On/Off" for these paragraphs. Then use promote from toolbar to set these paragraphs at different level.
        When Select paragraghs at different level, change their default bullets to different graphic bullets from right-click->Numbering/Bullets... and switch to graphic tab.
        When Insert some text between two paragraphs which have graphic bullets.
        When Select some default graphic bullet and modify it to other format graphic bullet
        When select some default graphic bullet and delete it
        When undo all previous steps.then redo all previous steps
        When save the sample file to *.odt format then reload then save to *.doc format, then reload again
        When close the sample file and reopen it with MS word 2003
        Then can reopen it and all graphic bullet display well.
