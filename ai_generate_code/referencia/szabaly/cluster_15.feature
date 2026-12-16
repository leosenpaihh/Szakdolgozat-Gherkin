# Cluster: 15
# Referencia: szabalyalapu
# Tesztesetek száma: 3

Feature: Cluster 15

# Source: AOOTest-248_Graphic_Bullet-Export-customized.html
    Scenario: AOOTest-248 Graphic Bullet-Export-customized
        Given open the sample file in symphony,and check the all bullets
        When go to page 4,,insert some text between two line text which have customized graphic bullets.
        When select some customized graphic bullet and modify it to other format graphic bullet
        When select some customized graphic bullet and delete it
        When undo all previous steps.then redo all previous steps
        When save the sample file in *.doc type,then reopen it with MS office 2003
        When close the sample file ,then reopen it with symphony
        Then can reopen it and all graphic bullet display well

# Source: AOOTest-250_Graphic_Bullet-Export-Indent.html
    Scenario: AOOTest-250 Graphic Bullet-Export-Indent
        Given open the sample file with symphony
        When go to page 6,insert some text between two line text with increase indent 22 times
        When select some graphic bullet with increase indent 2 times and modify it to other format graphic bullet
        When select some graphic bullet with increase indent 1 time and delete it
        When undo all previous steps.then redo all previous steps
        When save the sample file in *.doc type,then reopen it with symphony
        When close the sample file and reopen it with MS word 2003
        Then can reopen it and all graphic bullet display well.

# Source: AOOTest-251_Graphic_Bullet-Export-Multilevel.html
    Scenario: AOOTest-251 Graphic Bullet-Export-Multilevel
        Given open the sample file with AOO
        When go to page 6,insert some text between two line text with different level graphic bullet
        When select some different level graphic bullet and modify it to other format graphic bullet
        When select some different level graphic bullet and delete it
        When undo all previous steps.then redo all previous steps
        When save the sample file in *.doc type,then reopen it with AOO
        When close the sample file and reopen it with MS word 2003
        Then can reopen it and all graphic bullet display well.
