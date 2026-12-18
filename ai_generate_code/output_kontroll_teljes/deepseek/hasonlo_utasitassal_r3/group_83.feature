# Csoport: 83
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-246_Graphic_Bullet-indent.html
# Teszt: AOOTest-242_Graphic_Bullet-default.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-245_Graphic_Bullet-Multilevel.html

Feature: Import and handle graphic bullets from MS Word 2003 documents in AOO

Scenario Outline: Verify graphic bullet types in imported MS Word 2003 documents
  Given launch AOO and open the sample file "<sample_file>"
  Then can open the sample file
  When go to page "<page>" and check the "<bullet_type>" graphic bullet
  Then it should be same with MS 2003 office
  When select some "<bullet_type>" graphic bullet and modify to other format graphic bullet
  Then bullet will be modified correctly
  When select one "<bullet_type>" graphic bullet and delete it
  Then can delete successfully
  When insert some text between two line text which have "<bullet_type>" graphic bullets
  Then bullet will be added automatically beyond this text
  When select some "<bullet_type>" graphic bullets and increase indent many times and then decrease indent many times
  Then can increase/decrease indent correctly
  When undo all previous steps and then redo all previous steps
  Then redo/undo correctly
  When save the sample file in "*.odt" type and reopen it with AOO
  Then can open it and all graphic bullet is shown correctly
  When save the sample file in "*.doc" type and reopen it with "<app>"
  Then can open it and all graphic bullet is shown correctly

  Examples:
    | sample_file                              | page | bullet_type            | app            |
    | AOOTest-242_Graphic_Bullet-default.html | 2    | default                | MS office      |
    | AOOTest-243_Graphic_Bullet-customized.html | 4 | customized            | MS word 2003   |
    | AOOTest-244_Graphic_Bullet-complext.html | 8   | complex                | AOO            |
    | AOOTest-245_Graphic_Bullet-Multilevel.html | 6 | multilevel            | MS word 2003   |
    | AOOTest-246_Graphic_Bullet-indent.html  | 6    | indent                 | AOO            |
