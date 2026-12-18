# Csoport: 83
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-246_Graphic_Bullet-indent.html
# Teszt: AOOTest-242_Graphic_Bullet-default.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-245_Graphic_Bullet-Multilevel.html

Feature: Graphic bullet import from MS Word 2003 documents into Symphony

Background:
  Given the purpose is that MS Word 2003 Documents containing graphic bullets can be imported into Symphony correctly

Scenario Outline: Verify graphic bullets of type <bulletType> on page <pageNumber>
  Given launch AOO and open the sample file <sampleFile>
  Then can open the sample file
  When go to page <pageNumber> and check the <bulletType> graphic bullet
  Then it should be the same as MS 2003 office
  When select some <bulletType> graphic bullet and modify to other format graphic bullet
  Then bullet will be modified correctly
  When select one <bulletType> graphic bullet and delete it
  Then can delete successfully
  When insert some text between two lines of text which have <bulletType> graphic bullets
  Then bullet will be added automatically beyond this text
  When select some <bulletType> graphic bullets and increase indent many times and then decrease indent many times
  Then can increase/decrease indent correctly
  When undo all previous steps then redo all previous steps
  Then redo/undo correctly
  When save the sample file in *.odt type and reopen it with AOO
  Then can open it and all graphic bullets are shown correctly
  When save the sample file in *.doc type and reopen it with <reopenApp>
  Then can open it and all graphic bullets are shown correctly

  Examples:
    | bulletType          | pageNumber | sampleFile                        | reopenApp     |
    | default             | 2          | AOOTest-242_Graphic_Bullet-default.html    | MS office     |
    | customized          | 4          | AOOTest-243_Graphic_Bullet-customized.html | MS word 2003  |
    | complex             | 8          | AOOTest-244_Graphic_Bullet-complext.html   | AOO           |
    | multilevel          | 6          | AOOTest-245_Graphic_Bullet-Multilevel.html | MS word 2003  |
    | indent              | 6          | AOOTest-246_Graphic_Bullet-indent.html     | AOO           |
