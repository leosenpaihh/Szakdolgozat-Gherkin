# Cluster: 15
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-248_Graphic_Bullet-Export-customized.html
Feature: Export Customized Graphic Bullets to MS Word 2003

  Background:
    Given the purpose is to ensure the Symphony document containing graphic bullets can be exported into MS Word 2003 correctly

  Scenario: Verify Graphic Bullets Export
    Given I open the sample file in Symphony
    Then I check that all bullets can open and display correctly
    When I go to page 4 and insert some text between two lines of text which have customized graphic bullets
    Then a bullet will be added automatically beyond this text
    When I select some customized graphic bullet and modify it to another format graphic bullet
    Then I can modify it successfully
    When I select some customized graphic bullet and delete it
    Then I can delete it successfully
    When I undo all previous steps and then redo all previous steps
    Then the undo and redo actions are successful
    When I save the sample file in *.doc type and then reopen it with MS Office 2003
    Then I can reopen it and all graphic bullets display well
    When I close the sample file and then reopen it with Symphony
    Then I can reopen it and all graphic bullets display well

# Source: AOOTest-250_Graphic_Bullet-Export-Indent.html
Feature: Export Graphic Bullets to MS Word 2003

  Background:
    Given the purpose is the symphony document containing graphic bullets can be exported into MS Word 2003 correctly

  Scenario: Exporting and modifying graphic bullets
    When I open the sample file with symphony
    Then I can open it and all bullets display well

    When I go to page 6 and insert some text between two lines with increase indent 22 times
    Then a bullet will be added automatically beyond this text

    When I select some graphic bullet with increase indent 2 times and modify it to another format graphic bullet
    Then I can modify it successfully

    When I select some graphic bullet with increase indent 1 time and delete it
    Then I can delete successfully

    When I undo all previous steps and then redo all previous steps
    Then undo/redo is okay

    When I save the sample file in *.doc type and then reopen it with symphony
    Then I can reopen it and all graphic bullets display well

    When I close the sample file and reopen it with MS Word 2003
    Then I can reopen it and all graphic bullets display well

# Source: AOOTest-251_Graphic_Bullet-Export-Multilevel.html
Feature: Exporting Graphic Bullets to MS Word 2003

  Background:
    Given the purpose is the symphony document containing graphic bullets can be exported into MS Word 2003 correctly

  Scenario: Export graphic bullets from AOO to MS Word 2003
    When I open the sample file with AOO
    Then I can open it and all bullets display well

    When I go to page 6 and insert some text between two line text with different level graphic bullet
    Then a bullet will be added automatically beyond this text

    When I select some different level graphic bullet and modify it to other format graphic bullet
    Then I can modify it successfully

    When I select some different level graphic bullet and delete it
    Then I can delete successfully

    When I undo all previous steps and then redo all previous steps
    Then undo/redo is ok

    When I save the sample file in *.doc type and then reopen it with AOO
    Then I can reopen it and all graphic bullets display well

    When I close the sample file and reopen it with MS Word 2003
    Then I can reopen it and all graphic bullets display well

