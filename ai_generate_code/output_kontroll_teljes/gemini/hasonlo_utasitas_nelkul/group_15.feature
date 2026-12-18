# Csoport: 15
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html

Feature: Graphic Bullet Export to MS Word 2003

  Scenario: AOOTest-248 Graphic Bullet Export customized
    Given I open the sample file in Symphony
    Then all bullets should display correctly
    When I go to page 4 and insert text between two lines with customized graphic bullets
    Then a bullet should be added automatically
    When I select a customized graphic bullet and modify it to another format
    Then the modification should be successful
    When I select a customized graphic bullet and delete it
    Then the deletion should be successful
    When I undo all previous steps and then redo all previous steps
    Then undo and redo should function correctly
    When I save the file as a .doc type and reopen it with MS Office 2003
    Then all graphic bullets should display well
    When I close the file and reopen it with Symphony
    Then all graphic bullets should display well

  Scenario: AOOTest-250 Graphic Bullet Export Indent
    Given I open the sample file with Symphony
    Then all bullets should display well
    When I go to page 6 and insert text between two lines with increased indent
    Then a bullet should be added automatically
    When I select a graphic bullet with increased indent and modify it to another format
    Then the modification should be successful
    When I select a graphic bullet with increased indent and delete it
    Then the deletion should be successful
    When I undo all previous steps and then redo all previous steps
    Then undo and redo should function correctly
    When I save the file as a .doc type and reopen it with Symphony
    Then all graphic bullets should display well
    When I close the file and reopen it with MS Word 2003
    Then all graphic bullets should display well

  Scenario: AOOTest-251 Graphic Bullet Export Multilevel
    Given I open the sample file with AOO
    Then all bullets should display well
    When I go to page 6 and insert text between two lines with different level graphic bullets
    Then a bullet should be added automatically
    When I select a different level graphic bullet and modify it to another format
    Then the modification should be successful
    When I select a different level graphic bullet and delete it
    Then the deletion should be successful
    When I undo all previous steps and then redo all previous steps
    Then undo and redo should function correctly
    When I save the file as a .doc type and reopen it with AOO
    Then all graphic bullets should display well
    When I close the file and reopen it with MS Word 2003
    Then all graphic bullets should display well
