# Csoport: 15
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html

Feature: Export Symphony documents containing graphic bullets to MS Word 2003

  Background:
    Given the purpose is that a Symphony document containing graphic bullets can be exported into MS Word 2003 correctly

  Scenario Outline: Graphic bullets with <variant> can be exported and preserved
    When I open the sample file "<sampleFile>" with <application>
    Then all bullets display correctly
    When I go to page <page>, insert some text between two line text which have <bulletType>
    Then bullet will be added automatically beyond this text
    When I select some <bulletType> and modify it to other format graphic bullet
    Then it can modify successfully
    When I select some <bulletType> and delete it
    Then it can delete successfully
    When I undo all previous steps, then redo all previous steps
    Then undo and redo ok
    When I save the sample file in *.doc type, then reopen it with <application>
    Then the file can be reopened and all graphic bullet display well
    When I close the sample file, then reopen it with <secondApplication>
    Then the file can be reopened and all graphic bullet display well

    Examples:
      | variant    | sampleFile                                          | application | secondApplication | page | bulletType                         |
      | customized | AOOTest-248_Graphic_Bullet-Export-customized.html | Symphony    | Symphony          | 4    | customized graphic bullets         |
      | indent     | AOOTest-250_Graphic_Bullet-Export-Indent.html      | Symphony    | Symphony          | 6    | graphic bullet with increase indent |
      | multilevel | AOOTest-251_Graphic_Bullet-Export-Multilevel.html  | AOO         | MS word 2003      | 6    | graphic bullet with different level |
