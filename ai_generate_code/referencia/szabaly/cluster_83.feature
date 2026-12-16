# Cluster: 83
# Referencia: szabalyalapu
# Tesztesetek száma: 5

Feature: Cluster 83

# Source: AOOTest-244_Graphic_Bullet-complext.html
    Scenario: AOOTest-244 Graphic Bullet-complext
        Given launch AOO,open the sample file
        When Go to page8, check the complex graphic bullet
        When select some graphic bullet and modify to other format graphic bullet.
        When select one graphic bullet, and delete it.
        When insert some text between two line text which have different graphic bullets.
        When select some complex bullets and increase indent many times,and then decrease indent many times.
        When undo all previous steps,then redo all previous steps
        When save the sample file in *.doc type,and reopen it with AOO
        When save the sample file in *.odt type,and reopen it with AOO
        Then can open it,and all graphic bullet is shown correctly.

# Source: AOOTest-246_Graphic_Bullet-indent.html
    Scenario: AOOTest-246 Graphic Bullet-indent
        Given launch AOO,open the sample file
        When Go to page6, check the indent graphic bullet
        When select some graphic bullet with increase indent one time and modify to other format graphic bullet.
        When select one graphic bullet with increase indent two times, and delete it.
        When insert some text between two line text which have different level graphic bullets
        When select some graphic bullets and increase indent many times,and then decrease indent many times.
        When undo all previous steps,then redo all previous steps
        When save the sample file in *.odt type,and reopen it with AOO
        When save the sample in *.doc type,and reopen it with AOO
        Then can open it,and all graphic bullet is shown correctly.

# Source: AOOTest-242_Graphic_Bullet-default.html
    Scenario: AOOTest-242 Graphic Bullet-default
        Given launch AOO,open the sample file
        When Go to page2, check the default graphic bullet
        When select some default graphic bullet and modify to other format graphic bullet.
        When select one default graphic bullet, and delete it.
        When insert some text between two line text which have default graphic bullets.
        When select some default graphic bullets and increase indent many times,and then decrease indent many times.
        When undo all previous steps,then redo all previous steps
        When save the sample file in *.odt type,and reopen it with AOO
        When save the sample file in *.doc type,and reopen it with MS office
        Then can open it,and all graphic bullet is shown correctly.

# Source: AOOTest-243_Graphic_Bullet-customized.html
    Scenario: AOOTest-243 Graphic Bullet-customized
        Given launch AOO,open the sample file
        When Go to page4, check the customized graphic bullet
        When select some customized graphic bullet and modify to other format graphic bullet.
        When select one customized graphic bullet, and delete it.
        When insert some text between two line text which have customized graphic bullets.
        When select some customized graphic bullets and increase indent many times,and then decrease indent many times.
        When undo all previous steps,then redo all previous steps
        When save the sample file in *.odt type,and then reopen it with AOO
        When save the sample file in *.doc type,and reopen it with MS word 2003
        Then can open it,and all graphic bullet is shown correctly.

# Source: AOOTest-245_Graphic_Bullet-Multilevel.html
    Scenario: AOOTest-245 Graphic Bullet-Multilevel
        Given launch AOO,open the sample file
        When Go to page6, check the multilevel graphic bullet
        When select some different level graphic bullet and modify to other format graphic bullet.
        When select some different level graphic bullet, and delete it.
        When insert some text between two line text which have different level graphic bullets.
        When select some different level graphic bullets and increase indent many times,and then decrease indent many times.
        When undo all previous steps,then redo all previous steps
        When save the sample file in *.odt type,and reopen it with AOO
        When save the sample file in *.doc type,and reopen it with MS word 2003
        Then can open it,and all graphic bullet is shown correctly.
