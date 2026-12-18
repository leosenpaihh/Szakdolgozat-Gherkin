# Cluster: 15
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 15

# Source: AOOTest-248_Graphic_Bullet-Export-customized.html
    Scenario: AOOTest-248 Graphic Bullet-Export-customized
        Given open the sample file in symphony,and check the all bullets
        Then can open it and all bullets display correctly.
        When go to page 4,,insert some text between two line text which have customized graphic bullets.
        Then bullet will be added automatically beyond this text
        When select some customized graphic bullet and modify it to other format graphic bullet
        Then can modify it successfully
        When select some customized graphic bullet and delete it
        Then can delete successfully
        When undo all previous steps.then redo all previous steps
        Then undo\redo ok
        When save the sample file in *.doc type,then reopen it with MS office 2003
        Then can reopen it and all graphic bullet display well.
        When close the sample file ,then reopen it with symphony
        Then can reopen it and all graphic bullet display well

# Source: AOOTest-250_Graphic_Bullet-Export-Indent.html
    Scenario: AOOTest-250 Graphic Bullet-Export-Indent
        Given open the sample file with symphony
        Then can open it and all bullets display well
        When go to page 6,insert some text between two line text with increase indent 22 times
        Then bullet will be added automatically beyond this text
        When select some graphic bullet with increase indent 2 times and modify it to other format graphic bullet
        Then can modify it successfully
        When select some graphic bullet with increase indent 1 time and delete it
        Then can delete successfully
        When undo all previous steps.then redo all previous steps
        Then undo\redo ok
        When save the sample file in *.doc type,then reopen it with symphony
        Then can reopen it and all graphic bullet display well.
        When close the sample file and reopen it with MS word 2003
        Then can reopen it and all graphic bullet display well.

# Source: AOOTest-251_Graphic_Bullet-Export-Multilevel.html
    Scenario: AOOTest-251 Graphic Bullet-Export-Multilevel
        Given open the sample file with AOO
        Then can open it and all bullets display well
        When go to page 6,insert some text between two line text with different level graphic bullet
        Then bullet will be added automatically beyond this text
        When select some different level graphic bullet and modify it to other format graphic bullet
        Then can modify it successfully
        When select some different level graphic bullet and delete it
        Then can delete successfully
        When undo all previous steps.then redo all previous steps
        Then undo\redo ok
        When save the sample file in *.doc type,then reopen it with AOO
        Then can reopen it and all graphic bullet display well.
        When close the sample file and reopen it with MS word 2003
        Then can reopen it and all graphic bullet display well.
