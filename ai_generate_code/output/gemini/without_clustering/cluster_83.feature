# Cluster: 83
# AI: GEMINI
# Tesztesetek száma: 5

# Source: AOOTest-244_Graphic_Bullet-complext.html
Feature: Import MS Word 2003 Document with graphic bullets

Background:
Given AOO is launched
And the sample file AOOTest-244_Graphic_Bullet-complext.html is opened

Scenario: Verify graphic bullet functionality and document compatibility
Then the sample file can be opened
When I go to page 8 and check the complex graphic bullet
Then it should be same with MS 2003 office
When I select some graphic bullet and modify it to another format
Then the bullet should be modified correctly
When I select one graphic bullet and delete it
Then it can be deleted successfully
When I insert text between two lines that have different graphic bullets
Then the bullet should be added automatically
When I increase the indent of complex bullets many times
And I decrease the indent many times
Then I can increase and decrease the indent correctly
When I undo all previous steps
And I redo all previous steps
Then the redo and undo should work correctly
When I save the sample file in .doc type
And I reopen it with AOO
Then it can be opened and all graphic bullets are shown correctly
When I save the sample file in .odt type
And I reopen it with AOO
Then it can be opened and all graphic bullets are shown correctly

# Source: AOOTest-246_Graphic_Bullet-indent.html
Feature: Graphic bullet indentation for MS Word 2003 documents

Background:
Given AOO is launched
And the sample file AOOTest-246_Graphic_Bullet-indent.html is opened

Scenario: Verify graphic bullet indentation and manipulation
When I navigate to page 6
Then the indent graphic bullet should match MS Word 2003
When I select a graphic bullet and increase indent one time
And I modify it to another graphic bullet format
Then the bullet should be modified correctly
When I select a graphic bullet with indent increased two times
And I delete the bullet
Then the bullet should be deleted successfully
When I insert text between two lines with different level graphic bullets
Then the bullet should be added automatically
When I increase and decrease the indent of graphic bullets multiple times
Then the indent should be adjusted correctly
When I undo all previous steps
And I redo all previous steps
Then the actions should be undone and redone correctly
When I save the file as .odt and reopen it with AOO
Then the file should open with all graphic bullets shown correctly
When I save the file as .doc and reopen it with AOO
Then the file should open with all graphic bullets shown correctly

# Source: AOOTest-242_Graphic_Bullet-default.html
Feature: Import and manipulate graphic bullets from MS Word 2003 documents in AOO

  Background:
    Given I have launched AOO
    And I have opened the sample file "AOOTest-242_Graphic_Bullet-default.html"

  Scenario: Verify graphic bullet functionality in AOO
    Then I can open the sample file
    When I go to page 2
    Then the default graphic bullet should be the same as in MS Office 2003
    When I select a default graphic bullet and modify it to another graphic bullet format
    Then the bullet should be modified correctly
    When I select a default graphic bullet and delete it
    Then I can delete it successfully
    When I insert text between two lines that have default graphic bullets
    Then a bullet should be added automatically to the new text
    When I select default graphic bullets and increase the indent multiple times
    And I decrease the indent multiple times
    Then I can increase and decrease the indent correctly
    When I undo all previous steps
    And I redo all previous steps
    Then the redo and undo should perform correctly
    When I save the file as an ODT file and reopen it with AOO
    Then the file should open and all graphic bullets should be shown correctly
    When I save the file as a DOC file and reopen it with MS Office
    Then the file should open and all graphic bullets should be shown correctly

# Source: AOOTest-243_Graphic_Bullet-customized.html
Feature: Import and manipulate MS Word 2003 graphic bullets in Symphony

Background:
Given AOO is launched
And the sample file "AOOTest-243_Graphic_Bullet-customized.html" is opened

Scenario: Verify customized graphic bullets functionality
When I navigate to page 4
Then the customized graphic bullet should match MS Office 2003 formatting
When I select a customized graphic bullet and modify it to a different graphic bullet format
Then the bullet should be modified correctly
When I select a customized graphic bullet and delete it
Then it should be deleted successfully
When I insert text between two lines containing customized graphic bullets
Then a bullet should be added automatically to the new line
When I increase the indent of customized graphic bullets multiple times
And I decrease the indent multiple times
Then the indent should increase and decrease correctly
When I undo all previous steps
And I redo all previous steps
Then the actions should be undone and redone correctly
When I save the file as an ODT document
And I reopen the ODT file with AOO
Then the graphic bullets should be shown correctly
When I save the file as a DOC document
And I reopen the DOC file with MS Word 2003
Then the graphic bullets should be shown correctly

# Source: AOOTest-245_Graphic_Bullet-Multilevel.html
Feature: Graphic Bullet Multilevel import in Symphony

Background:
Given the purpose is the MS Word 2003 Document containing graphic bullets can be imported into Symphony correctly

Scenario: Validate graphic bullet functionality in the document
Given I launch AOO and open the sample file AOOTest-245_Graphic_Bullet-Multilevel.html
Then I can open the sample file

Scenario: Verify multilevel graphic bullets
Given I go to page 6
When I check the multilevel graphic bullet
Then it should be same with MS 2003 office

Scenario: Modify and delete graphic bullets
Given I select some different level graphic bullets
When I modify them to other format graphic bullets
Then the bullet will be modified correctly
And I select some different level graphic bullets
When I delete them
Then I can delete successfully

Scenario: Insert text between bullets
Given a document with two lines of text having different level graphic bullets
When I insert some text between the two lines
Then the bullet will be added automatically beyond this text

Scenario: Increase and decrease indent
Given I select some different level graphic bullets
When I increase indent many times
And I decrease indent many times
Then I can increase or decrease indent correctly

Scenario: Undo and redo operations
Given I have performed previous operations
When I undo all previous steps
And I redo all previous steps
Then redo or undo correctly

Scenario: Save and reopen document
Given I have modified the sample file
When I save the sample file in *.odt type
And I reopen it with AOO
Then I can open it and all bullets display well
When I save the sample file in *.doc type
And I reopen it with MS word 2003
Then I can open it and all graphic bullets are shown correctly

