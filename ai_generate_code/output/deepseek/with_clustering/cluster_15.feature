# Cluster: 15
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Graphic Bullet Export

  Scenario Outline: Verify graphic bullets are preserved when exporting Symphony documents to MS Word 2003
    Given the sample file "<sampleFile>" is opened in "<application>"
    Then all bullets display correctly
    When I go to page "<page>", insert text between two lines of text with "<bulletType>" bullets
    Then a bullet is added automatically beyond this text
    When I select some "<bulletType>" bullets and modify them to another graphic bullet format
    Then the modification succeeds
    When I select some "<bulletType>" bullets and delete them
    Then the deletion succeeds
    When I undo all previous steps and then redo all previous steps
    Then undo and redo succeed
    When I save the sample file in *.doc type and reopen it with "<application>"
    Then all graphic bullets display well
    When I close the sample file and reopen it with "<reopenApplication>"
    Then all graphic bullets display well

    Examples:
      | sampleFile                              | application | page | bulletType          | reopenApplication |
      | AOOTest-248_Graphic_Bullet-Export-customized.html | Symphony    | 4    | customized graphic  | Symphony          |
      | AOOTest-250_Graphic_Bullet-Export-Indent.html     | Symphony    | 6    | increased indent    | MS Word 2003      |
      | AOOTest-251_Graphic_Bullet-Export-Multilevel.html | AOO         | 6    | multilevel graphic  | MS Word 2003      |