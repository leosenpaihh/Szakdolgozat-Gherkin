# Csoport: 83
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-246_Graphic_Bullet-indent.html
# Teszt: AOOTest-242_Graphic_Bullet-default.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-245_Graphic_Bullet-Multilevel.html

Feature: MS Word 2003 Document Graphic Bullet Import Verification

  Background:
    Given the purpose is the MS Word 2003 Document containing graphic bullets can be imported into Symphony correctly.

  Scenario Outline: Verify graphic bullet functionality
    Given launch AOO, open the sample file
    Then can open the sample file
    When Go to page <pageNumber>, check the <bulletType> graphic bullet
    Then it should be same with MS 2003 office
    When select some <bulletType> graphic bullet and modify to other format graphic bullet
    Then bullet will be modified correctly
    When select one <bulletType> graphic bullet, and delete it
    Then can delete successfully
    When insert some text between two line text which have <bulletType> graphic bullets
    Then bullet will be added automatically beyond this text
    When select some <bulletType> graphic bullets and increase indent many times, and then decrease indent many times
    Then can increase\decrease indent correctly
    When undo all previous steps, then redo all previous steps
    Then redo\undo correctly
    When save the sample file in <fileType> type, and reopen it with AOO
    Then can open it, and all graphic bullet is shown correctly
    Examples:
      | pageNumber | bulletType    | fileType |
      | 8          | complex       | doc      |
      | 6          | indent        | odt      |
      | 2          | default       | odt      |
      | 4          | customized     | doc      |
      | 6          | multilevel    | odt      |
