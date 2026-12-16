# Cluster: 15
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-248_Graphic_Bullet-Export-customized.html
Feature: Graphic bullet export customization

Scenario: Verify symphony document with graphic bullets can be exported to MS Word 2003 correctly
Given I open the sample file in Symphony
And I check all bullets
Then the file should open and all bullets should display correctly
When I go to page 4
And I insert text between two lines that have customized graphic bullets
Then a bullet should be added automatically beyond this text
When I select a customized graphic bullet
And I modify it to another graphic bullet format
Then I should be able to modify it successfully
When I select a customized graphic bullet
And I delete it
Then I should be able to delete it successfully
When I undo all previous steps
And I redo all previous steps
Then the undo and redo actions should be successful
When I save the sample file as a .doc file
And I reopen it with MS Office 2003
Then the file should open and all graphic bullets should display correctly
When I close the sample file
And I reopen it with Symphony
Then the file should open and all graphic bullets should display correctly

# Source: AOOTest-250_Graphic_Bullet-Export-Indent.html
Feature: Graphic Bullet Export and Indent

  Scenario: Symphony document containing graphic bullets can be exported into MS word 2003 correctly
    Given I open the sample file with symphony
    Then I can open it and all bullets display well
    When I go to page 6 and insert some text between two lines with increase indent 22 times
    Then a bullet will be added automatically beyond this text
    When I select some graphic bullet with increase indent 2 times and modify it to another format graphic bullet
    Then I can modify it successfully
    When I select some graphic bullet with increase indent 1 time and delete it
    Then I can delete it successfully
    When I undo all previous steps
    And I redo all previous steps
    Then undo and redo are performed successfully
    When I save the sample file in doc type
    And I reopen it with symphony
    Then I can reopen it and all graphic bullet display well
    When I close the sample file
    And I reopen it with MS word 2003
    Then I can reopen it and all graphic bullet display well

# Source: AOOTest-251_Graphic_Bullet-Export-Multilevel.html
Feature: Export symphony document containing graphic bullets to MS Word 2003

  Background:
    Given I have the sample file AOOTest-251_Graphic_Bullet-Export-Multilevel.html
    And I open the sample file with AOO
    Then the file opens and all bullets display well

  Scenario: Verify graphic bullet functionality and export to MS Word 2003
    When I go to page 6
    And I insert some text between two lines of text with different level graphic bullets
    Then a bullet is added automatically beyond this text
    When I select some different level graphic bullets
    And I modify them to another format of graphic bullet
    Then I can modify them successfully
    When I select some different level graphic bullets
    And I delete them
    Then I can delete them successfully
    When I undo all previous steps
    And I redo all previous steps
    Then the undo and redo actions are successful
    When I save the sample file as a .doc file
    And I reopen it with AOO
    Then I can reopen it and all graphic bullets display well
    When I close the sample file
    And I reopen it with MS Word 2003
    Then I can reopen it and all graphic bullets display well

