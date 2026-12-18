# Cluster: 83
# AI: OPENAI
# Tesztesetek száma: 5

# Source: AOOTest-244_Graphic_Bullet-complext.html
Feature: Importing MS Word 2003 Document with Graphic Bullets into Symphony

  Background:
    Given the purpose is to verify that the MS Word 2003 Document containing graphic bullets can be imported into Symphony correctly

  Scenario: Import and manipulate graphic bullets
    Given launch AOO and open the sample file
    Then can open the sample file
    
    When I go to page 8 and check the complex graphic bullet
    Then it should be the same as MS 2003 office
    
    When I select some graphic bullet and modify it to another format graphic bullet
    Then bullet will be modified correctly
    
    When I select one graphic bullet and delete it
    Then can delete successfully
    
    When I insert some text between two lines of text which have different graphic bullets
    Then bullet will be added automatically beyond this text
    
    When I select some complex bullets and increase indent many times and then decrease indent many times
    Then can increase and decrease indent correctly
    
    When I undo all previous steps and then redo all previous steps
    Then redo and undo correctly
    
    When I save the sample file in *.doc type and reopen it with AOO
    Then can open it and all graphic bullets are shown correctly

    When I save the sample file in *.odt type and reopen it with AOO
    Then can open it and all graphic bullets are shown correctly

# Source: AOOTest-246_Graphic_Bullet-indent.html
Feature: Import MS Word 2003 Document with Graphic Bullets

  Background:
    Given the application AOO is launched
    And the sample file is opened

  Scenario: Verify import of graphic bullets from MS Word 2003 Document
    When I go to page 6
    Then I check the indent graphic bullet
    And it should be the same as in MS 2003 office

    When I select some graphic bullets and increase the indent one time
    And modify them to another format graphic bullet
    Then the bullets will be modified correctly

    When I select one graphic bullet, increase the indent two times, and delete it
    Then I can delete it successfully

    When I insert some text between two lines of text with different level graphic bullets
    Then a bullet will be added automatically beyond this text

    When I select some graphic bullets and increase the indent many times
    And then decrease the indent many times
    Then I can increase and decrease indent correctly

    When I undo all previous steps
    And then redo all previous steps
    Then I can redo and undo correctly

    When I save the sample file in *.odt type
    And reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly

    When I save the sample in *.doc type
    And reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly

# Source: AOOTest-242_Graphic_Bullet-default.html
Feature: Import MS Word 2003 Document with Graphic Bullets into Symphony

  Background:
    Given the purpose is to ensure the MS Word 2003 document containing graphic bullets can be imported into Symphony correctly

  Scenario: Importing and manipulating graphic bullets
    Given I launch AOO and open the sample file
    Then I can open the sample file
    When I go to page 2 and check the default graphic bullet
    Then it should be the same as in MS 2003 Office
    When I select some default graphic bullets and modify them to another format
    Then the bullets will be modified correctly
    When I select one default graphic bullet and delete it
    Then I can delete it successfully
    When I insert some text between two lines of text which have default graphic bullets
    Then bullets will be added automatically beyond this text
    When I select some default graphic bullets and increase the indent many times
    And I decrease the indent many times
    Then I can increase and decrease the indent correctly
    When I undo all previous steps and then redo all previous steps
    Then I can redo and undo correctly
    When I save the sample file as *.odt type and reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly
    When I save the sample file as *.doc type and reopen it with MS Office
    Then I can open it and all graphic bullets are shown correctly

# Source: AOOTest-243_Graphic_Bullet-customized.html
Feature: Import MS Word 2003 Document containing graphic bullets into Symphony

Background:
  Given the AOO application is launched
  And the sample file is opened

Scenario: Verify graphic bullet import and manipulation
  When I go to page 4
  Then I check the customized graphic bullet
  And it should be the same as in MS Word 2003
  When I select some customized graphic bullets and modify them to another format
  Then the bullet will be modified correctly
  When I select one customized graphic bullet and delete it
  Then I can delete it successfully
  When I insert some text between two lines of text with customized graphic bullets
  Then the bullet will be added automatically beyond this text
  When I select some customized graphic bullets and increase the indent multiple times
  And then decrease the indent multiple times
  Then I can increase and decrease the indent correctly
  When I undo all previous steps
  And then redo all previous steps
  Then I can redo and undo correctly
  When I save the sample file in *.odt format
  And then reopen it with AOO
  Then I can open it and all graphic bullets are shown correctly
  When I save the sample file in *.doc format
  And reopen it with MS Word 2003
  Then I can open it and all graphic bullets are shown correctly

# Source: AOOTest-245_Graphic_Bullet-Multilevel.html
Feature: Import MS Word 2003 Document with Graphic Bullets into Symphony

  Background:
    Given the purpose is to verify that the MS Word 2003 Document containing graphic bullets can be imported into Symphony correctly

  Scenario: Import and modify graphic bullets
    Given launch AOO and open the sample file
    Then can open the sample file
    Given go to page 6 and check the multilevel graphic bullet
    Then it should be the same with MS 2003 office
    Given select some different level graphic bullet and modify to other format graphic bullet
    Then bullet will be modified correctly
    Given select some different level graphic bullet and delete it
    Then can delete successfully
    Given insert some text between two line text which have different level graphic bullets
    Then bullet will be added automatically beyond this text
    Given select some different level graphic bullets and increase indent many times
    And then decrease indent many times
    Then can increase/decrease indent correctly
    Given undo all previous steps and then redo all previous steps
    Then redo/undo correctly
    Given save the sample file in *.odt type and reopen it with AOO
    Then can open it and all bullets display well
    Given save the sample file in *.doc type and reopen it with MS Word 2003
    Then can open it and all graphic bullet is shown correctly

