# Csoport: 15
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html

Feature: Graphic Bullet Export

  Scenario Outline: Export Symphony document with graphic bullets to MS Word 2003
    Given the sample file "<sampleFile>" is opened in "<application>"
    Then all graphic bullets display correctly
    When text is inserted between two lines with "<bulletType>" bullets on page <page>
    Then a bullet is added automatically beyond the inserted text
    When a graphic bullet with "<bulletType>" is selected and modified to another graphic bullet format
    Then the bullet is modified successfully
    When a graphic bullet with "<bulletType>" is selected and deleted
    Then the bullet is deleted successfully
    When all previous steps are undone and then redone
    Then undo and redo operations succeed
    When the sample file is saved as a .doc file and reopened in "<application>"
    Then all graphic bullets display correctly
    When the sample file is closed and reopened in "<verifyApplication>"
    Then all graphic bullets display correctly

    Examples:
      | sampleFile                                          | application | page | bulletType                | verifyApplication |
      | AOOTest-248_Graphic_Bullet-Export-customized.html   | symphony    | 4    | customized graphic        | MS office 2003    |
      | AOOTest-250_Graphic_Bullet-Export-Indent.html       | symphony    | 6    | increased indent          | MS word 2003      |
      | AOOTest-251_Graphic_Bullet-Export-Multilevel.html   | AOO         | 6    | different level graphic   | MS word 2003      |
