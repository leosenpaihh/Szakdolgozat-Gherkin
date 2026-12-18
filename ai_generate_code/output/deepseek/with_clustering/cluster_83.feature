# Cluster: 83
# AI: DEEPSEEK
# Tesztesetek száma: 5

Feature: Graphic bullet import from MS Word 2003 documents

  Background:
    Given the purpose is that an MS Word 2003 Document containing graphic bullets can be imported into Symphony correctly

  Scenario Outline: Graphic bullet types can be imported and manipulated correctly
    Given launch AOO and open the sample file "<sampleFile>"
    Then can open the sample file
    When go to "<page>" and check the "<bulletType>" graphic bullet
    Then it should be same with MS 2003 office
    When select some "<bulletType>" graphic bullet and modify to other format graphic bullet
    Then bullet will be modified correctly
    When select one "<bulletType>" graphic bullet and delete it
    Then can delete successfully
    When insert some text between two line text which have "<bulletType>" graphic bullets
    Then bullet will be added automatically beyond this text
    When select some "<bulletType>" graphic bullets and increase indent many times and then decrease indent many times
    Then can increase/decrease indent correctly
    When undo all previous steps and then redo all previous steps
    Then redo/undo correctly
    When save the sample file in "<saveFormat>" type and reopen it with "<app>"
    Then can open it and all graphic bullet is shown correctly

    Examples:
      | sampleFile                              | page  | bulletType           | saveFormat | app              |
      | AOOTest-244_Graphic_Bullet-complext     | page8 | complex              | *.doc      | AOO              |
      | AOOTest-246_Graphic_Bullet-indent       | page6 | indent               | *.odt      | AOO              |
      | AOOTest-242_Graphic_Bullet-default      | page2 | default              | *.odt      | AOO              |
      | AOOTest-243_Graphic_Bullet-customized   | page4 | customized           | *.odt      | AOO              |
      | AOOTest-245_Graphic_Bullet-Multilevel   | page6 | multilevel           | *.odt      | AOO              |

  Scenario Outline: Graphic bullet types can be saved in additional formats and reopened
    Given launch AOO and open the sample file "<sampleFile>"
    Then can open the sample file
    When save the sample file in "<saveFormat>" type and reopen it with "<app>"
    Then can open it and all graphic bullet is shown correctly

    Examples:
      | sampleFile                              | saveFormat | app              |
      | AOOTest-246_Graphic_Bullet-indent       | *.doc      | AOO              |
      | AOOTest-242_Graphic_Bullet-default      | *.doc      | MS office        |
      | AOOTest-243_Graphic_Bullet-customized   | *.doc      | MS word 2003     |
      | AOOTest-245_Graphic_Bullet-Multilevel   | *.doc      | MS word 2003     |