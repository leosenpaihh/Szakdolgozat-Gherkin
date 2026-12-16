# Cluster: 15
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-248_Graphic_Bullet-Export-customized.html
Feature: Export Symphony document with graphic bullets to MS Word 2003

Scenario: Export customized graphic bullets to MS Word 2003
  Given the sample file is opened in Symphony
  When I check all bullets
  Then I can open it and all bullets display correctly
  When I go to page 4 and insert some text between two line text which have customized graphic bullets
  Then bullet will be added automatically beyond this text
  When I select some customized graphic bullet and modify it to other format graphic bullet
  Then I can modify it successfully
  When I select some customized graphic bullet and delete it
  Then I can delete successfully
  When I undo all previous steps and then redo all previous steps
  Then undo redo is ok
  When I save the sample file in doc type and then reopen it with MS Office 2003
  Then I can reopen it and all graphic bullet display well
  When I close the sample file and then reopen it with Symphony
  Then I can reopen it and all graphic bullet display well

# Source: AOOTest-250_Graphic_Bullet-Export-Indent.html
Feature: Graphic Bullet Export Indent

Scenario: Export symphony document with graphic bullets to MS Word 2003
  Given the purpose is the symphony document containing graphic bullets can be exported into MS word 2003 correctly
  When open the sample file with symphony
  Then can open it and all bullets display well
  When go to page 6, insert some text between two line text with increase indent 22 times
  Then bullet will be added automatically beyond this text
  When select some graphic bullet with increase indent 2 times and modify it to other format graphic bullet
  Then can modify it successfully
  When select some graphic bullet with increase indent 1 time and delete it
  Then can delete successfully
  When undo all previous steps then redo all previous steps
  Then undo redo ok
  When save the sample file in *.doc type, then reopen it with symphony
  Then can reopen it and all graphic bullet display well
  When close the sample file and reopen it with MS word 2003
  Then can reopen it and all graphic bullet display well

# Source: AOOTest-251_Graphic_Bullet-Export-Multilevel.html
Feature: Export symphony document with graphic bullets to MS Word 2003

Scenario: Verify graphic bullets export correctly to MS Word 2003
  Given the sample file is opened with AOO
  Then it can be opened and all bullets display well
  When I go to page 6 and insert some text between two line text with different level graphic bullet
  Then bullet will be added automatically beyond this text
  When I select some different level graphic bullet and modify it to other format graphic bullet
  Then it can be modified successfully
  When I select some different level graphic bullet and delete it
  Then it can be deleted successfully
  When I undo all previous steps then redo all previous steps
  Then undo redo is ok
  When I save the sample file in *.doc type then reopen it with AOO
  Then it can be reopened and all graphic bullet display well
  When I close the sample file and reopen it with MS Word 2003
  Then it can be reopened and all graphic bullet display well

