# Csoport: 83
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-246_Graphic_Bullet-indent.html
# Teszt: AOOTest-242_Graphic_Bullet-default.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-245_Graphic_Bullet-Multilevel.html

Feature: Import MS Word 2003 Documents with Graphic Bullets

  Background:
    Given the purpose is the MS Word 2003 Document containing graphic bullets can be imported into Symphony correctly

  Scenario: Test Complex Graphic Bullets
    Given launch AOO, open the sample file
    Then can open the sample file
    Given Go to page 8, check the complex graphic bullet
    Then it should be same with MS 2003 office
    Given select some graphic bullet and modify to other format graphic bullet
    Then bullet will be modified correctly
    Given select one graphic bullet, and delete it
    Then can delete successfully
    Given insert some text between two line text which have different graphic bullets
    Then bullet will be added automatically beyond this text
    Given select some complex bullets and increase indent many times, and then decrease indent many times
    Then can increase\decrease indent correctly
    Given undo all previous steps, then redo all previous steps
    Then redo\undo correctly
    Given save the sample file in *.doc type, and reopen it with AOO
    Then can open it, and all graphic bullet is shown correctly
    Given save the sample file in *.odt type, and reopen it with AOO
    Then can open it, and all graphic bullet is shown correctly

  Scenario: Test Indent Graphic Bullets
    Given launch AOO, open the sample file
    Then can open the sample file
    Given Go to page 6, check the indent graphic bullet
    Then it should be same with MS 2003 office
    Given select some graphic bullet with increase indent one time and modify to other format graphic bullet
    Then bullet will be modified correctly
    Given select one graphic bullet with increase indent two times, and delete it
    Then can delete successfully
    Given insert some text between two line text which have different level graphic bullets
    Then bullet will be added automatically beyond this text
    Given select some graphic bullets and increase indent many times, and then decrease indent many times
    Then can increase\decrease indent correctly
    Given undo all previous steps, then redo all previous steps
    Then redo\undo correctly
    Given save the sample file in *.odt type, and reopen it with AOO
    Then can open it, and all graphic bullet is shown correctly
    Given save the sample in *.doc type, and reopen it with AOO
    Then can open it, and all graphic bullet is shown correctly

  Scenario: Test Default Graphic Bullets
    Given launch AOO, open the sample file
    Then can open the sample file
    Given Go to page 2, check the default graphic bullet
    Then it should be same with MS 2003 office
    Given select some default graphic bullet and modify to other format graphic bullet
    Then bullet will be modified correctly
    Given select one default graphic bullet, and delete it
    Then can delete successfully
    Given insert some text between two line text which have default graphic bullets
    Then bullet will be added automatically beyond this text
    Given select some default graphic bullets and increase indent many times, and then decrease indent many times
    Then can increase\decrease indent correctly
    Given undo all previous steps, then redo all previous steps
    Then redo\undo correctly
    Given save the sample file in *.odt type, and reopen it with AOO
    Then can open it, and all graphic bullet is shown correctly
    Given save the sample file in *.doc type, and reopen it with MS office
    Then can open it, and all graphic bullet is shown correctly

  Scenario: Test Customized Graphic Bullets
    Given launch AOO, open the sample file
    Then can open the sample file
    Given Go to page 4, check the customized graphic bullet
    Then it should be same with MS 2003 office
    Given select some customized graphic bullet and modify to other format graphic bullet
    Then bullet will be modified correctly
    Given select one customized graphic bullet, and delete it
    Then can delete successfully
    Given insert some text between two line text which have customized graphic bullets
    Then bullet will be added automatically beyond this text
    Given select some customized graphic bullets and increase indent many times, and then decrease indent many times
    Then can increase\decrease indent correctly
    Given undo all previous steps, then redo all previous steps
    Then redo\undo correctly
    Given save the sample file in *.odt type, and then reopen it with AOO
    Then can open it, and all graphic bullet is shown correctly
    Given save the sample file in *.doc type, and reopen it with MS word 2003
    Then can open it, and all graphic bullet is shown correctly

  Scenario: Test Multilevel Graphic Bullets
    Given launch AOO, open the sample file
    Then can open the sample file
    Given Go to page 6, check the multilevel graphic bullet
    Then it should be same with MS 2003 office
    Given select some different level graphic bullet and modify to other format graphic bullet
    Then bullet will be modified correctly
    Given select some different level graphic bullet, and delete it
    Then can delete successfully
    Given insert some text between two line text which have different level graphic bullets
    Then bullet will be added automatically beyond this text
    Given select some different level graphic bullets and increase indent many times, and then decrease indent many times
    Then can increase\decrease indent correctly
    Given undo all previous steps, then redo all previous steps
    Then redo\undo correctly
    Given save the sample file in *.odt type, and reopen it with AOO
    Then can open it and all bullets display well
    Given save the sample file in *.doc type, and reopen it with MS word 2003
    Then can open it, and all graphic bullet is shown correctly
