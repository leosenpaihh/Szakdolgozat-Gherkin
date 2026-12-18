# Csoport: 15
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html

Feature: Export Symphony Document with Graphic Bullets to MS Word 2003

  Background:
    Given the purpose is the symphony document containing graphic bullets can be exported into MS Word 2003 correctly

  Scenario Outline: Export customized graphic bullets
    Given open the sample file in symphony
    Then can open it and all bullets display correctly
    When go to page <page_number> and insert some text between two line text which have <bullet_type> graphic bullets
    Then bullet will be added automatically beyond this text
    When select some <bullet_type> graphic bullet and modify it to other format graphic bullet
    Then can modify it successfully
    When select some <bullet_type> graphic bullet and delete it
    Then can delete successfully
    When undo all previous steps and then redo all previous steps
    Then undo/redo ok
    When save the sample file in *.doc type and then reopen it with <application>
    Then can reopen it and all graphic bullet display well
    When close the sample file and reopen it with <application>
    Then can reopen it and all graphic bullet display well

  Examples:
    | page_number | bullet_type                      | application     |
    | 4           | customized                     | MS Office 2003  |
    | 6           | increase indent                 | Symphony         |
    | 6           | different level                 | MS Office 2003   |
