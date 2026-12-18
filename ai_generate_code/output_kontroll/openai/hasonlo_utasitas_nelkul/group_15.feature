# Csoport: 15
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html

Feature: Export Symphony Documents with Graphic Bullets

  Background: 
    Given the purpose is the symphony document containing graphic bullets can be exported into MS word 2003 correctly

  Scenario: Test case 1 - Export Customized Bullet
    Given open the sample file in symphony
    Then can open it and all bullets display correctly
    When go to page 4, insert some text between two line text which have customized graphic bullets
    Then bullet will be added automatically beyond this text
    When select some customized graphic bullet and modify it to other format graphic bullet
    Then can modify it successfully
    When select some customized graphic bullet and delete it
    Then can delete successfully
    When undo all previous steps then redo all previous steps
    Then undo/redo ok
    When save the sample file in *.doc type then reopen it with MS office 2003
    Then can reopen it and all graphic bullet display well
    When close the sample file then reopen it with symphony
    Then can reopen it and all graphic bullet display well

  Scenario: Test case 2 - Export Indented Bullet
    Given open the sample file with symphony
    Then can open it and all bullets display well
    When go to page 6, insert some text between two line text with increase indent 22 times
    Then bullet will be added automatically beyond this text
    When select some graphic bullet with increase indent 2 times and modify it to other format graphic bullet
    Then can modify it successfully
    When select some graphic bullet with increase indent 1 time and delete it
    Then can delete successfully
    When undo all previous steps then redo all previous steps
    Then undo/redo ok
    When save the sample file in *.doc type then reopen it with symphony
    Then can reopen it and all graphic bullet display well
    When close the sample file and reopen it with MS word 2003
    Then can reopen it and all graphic bullet display well

  Scenario: Test case 3 - Export Multilevel Bullet
    Given open the sample file with AOO
    Then can open it and all bullets display well
    When go to page 6, insert some text between two line text with different level graphic bullet
    Then bullet will be added automatically beyond this text
    When select some different level graphic bullet and modify it to other format graphic bullet
    Then can modify it successfully
    When select some different level graphic bullet and delete it
    Then can delete successfully
    When undo all previous steps then redo all previous steps
    Then undo/redo ok
    When save the sample file in *.doc type then reopen it with AOO
    Then can reopen it and all graphic bullet display well
    When close the sample file and reopen it with MS word 2003
    Then can reopen it and all graphic bullet display well
