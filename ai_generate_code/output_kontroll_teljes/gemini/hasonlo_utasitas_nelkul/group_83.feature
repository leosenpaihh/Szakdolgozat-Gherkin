# Csoport: 83
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-246_Graphic_Bullet-indent.html
# Teszt: AOOTest-242_Graphic_Bullet-default.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-245_Graphic_Bullet-Multilevel.html

Feature: Import and manipulate MS Word 2003 graphic bullets in AOO

  Scenario: Complex graphic bullet import and modification
    Given I launch AOO and open AOOTest-244_Graphic_Bullet-complext.html
    Then I should be able to open the sample file
    When I go to page 8 and check the complex graphic bullet
    Then it should be same with MS 2003 office
    When I select some graphic bullet and modify to other format graphic bullet
    Then the bullet will be modified correctly
    When I select one graphic bullet and delete it
    Then I can delete successfully
    When I insert some text between two lines of text which have different graphic bullets
    Then a bullet will be added automatically beyond this text
    When I select some complex bullets and increase indent many times, then decrease indent many times
    Then I can increase or decrease indent correctly
    When I undo all previous steps, then redo all previous steps
    Then I should be able to redo or undo correctly
    When I save the sample file in *.doc type and reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly
    When I save the sample file in *.odt type and reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly

  Scenario: Indent graphic bullet import and modification
    Given I launch AOO and open AOOTest-246_Graphic_Bullet-indent.html
    Then I should be able to open the sample file
    When I go to page 6 and check the indent graphic bullet
    Then it should be same with MS 2003 office
    When I select some graphic bullet with increased indent and modify to other format graphic bullet
    Then the bullet will be modified correctly
    When I select one graphic bullet with increased indent twice and delete it
    Then I can delete successfully
    When I insert some text between two lines of text which have different level graphic bullets
    Then a bullet will be added automatically beyond this text
    When I select some graphic bullets and increase indent many times, then decrease indent many times
    Then I can increase or decrease indent correctly
    When I undo all previous steps, then redo all previous steps
    Then I should be able to redo or undo correctly
    When I save the sample file in *.odt type and reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly
    When I save the sample file in *.doc type and reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly

  Scenario: Default graphic bullet import and modification
    Given I launch AOO and open AOOTest-242_Graphic_Bullet-default.html
    Then I should be able to open the sample file
    When I go to page 2 and check the default graphic bullet
    Then it should be same with MS 2003 office
    When I select some default graphic bullet and modify to other format graphic bullet
    Then the bullet will be modified correctly
    When I select one default graphic bullet and delete it
    Then I can delete successfully
    When I insert some text between two lines of text which have default graphic bullets
    Then a bullet will be added automatically beyond this text
    When I select some default graphic bullets and increase indent many times, then decrease indent many times
    Then I can increase or decrease indent correctly
    When I undo all previous steps, then redo all previous steps
    Then I should be able to redo or undo correctly
    When I save the sample file in *.odt type and reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly
    When I save the sample file in *.doc type and reopen it with MS office
    Then I can open it and all graphic bullets are shown correctly

  Scenario: Customized graphic bullet import and modification
    Given I launch AOO and open AOOTest-243_Graphic_Bullet-customized.html
    Then I should be able to open the sample file
    When I go to page 4 and check the customized graphic bullet
    Then it should be same with MS 2003 office
    When I select some customized graphic bullet and modify to other format graphic bullet
    Then the bullet will be modified correctly
    When I select one customized graphic bullet and delete it
    Then I can delete successfully
    When I insert some text between two lines of text which have customized graphic bullets
    Then a bullet will be added automatically beyond this text
    When I select some customized graphic bullets and increase indent many times, then decrease indent many times
    Then I can increase or decrease indent correctly
    When I undo all previous steps, then redo all previous steps
    Then I should be able to redo or undo correctly
    When I save the sample file in *.odt type and reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly
    When I save the sample file in *.doc type and reopen it with MS word 2003
    Then I can open it and all graphic bullets are shown correctly

  Scenario: Multilevel graphic bullet import and modification
    Given I launch AOO and open AOOTest-245_Graphic_Bullet-Multilevel.html
    Then I should be able to open the sample file
    When I go to page 6 and check the multilevel graphic bullet
    Then it should be same with MS 2003 office
    When I select some different level graphic bullet and modify to other format graphic bullet
    Then the bullet will be modified correctly
    When I select some different level graphic bullet and delete it
    Then I can delete successfully
    When I insert some text between two lines of text which have different level graphic bullets
    Then a bullet will be added automatically beyond this text
    When I select some different level graphic bullets and increase indent many times, then decrease indent many times
    Then I can increase or decrease indent correctly
    When I undo all previous steps, then redo all previous steps
    Then I should be able to redo or undo correctly
    When I save the sample file in *.odt type and reopen it with AOO
    Then I can open it and all bullets display well
    When I save the sample file in *.doc type and reopen it with MS word 2003
    Then I can open it and all graphic bullets are shown correctly
