# Cluster: 83
# AI: OPENAI
# Tesztesetek száma: 5

Feature: Import MS Word 2003 Documents with Graphic Bullets

  Background:
    Given the purpose is the MS Word 2003 Document containing graphic bullets can be imported into Symphony correctly

  Scenario Outline: Test graphic bullet functionality
    Given launch AOO, open the sample file
    Then can open the sample file
    And Go to page <PageNumber>, check the <BulletType> graphic bullet
    Then it should be same with MS 2003 office
    And select some <BulletType> graphic bullet and modify to other format graphic bullet
    Then bullet will be modified correctly
    And select one <BulletType> graphic bullet, and delete it
    Then can delete successfully
    And insert some text between two line text which have <BulletType> graphic bullets
    Then bullet will be added automatically beyond this text
    And select some <BulletType> graphic bullets and increase indent many times, and then decrease indent many times
    Then can increase/decrease indent correctly
    And undo all previous steps, then redo all previous steps
    Then redo/undo correctly
    And save the sample file in *.odt type, and reopen it with AOO
    Then can open it, and all graphic bullet is shown correctly
    And save the sample file in *.doc type, and reopen it with <Application>
    Then can open it, and all graphic bullet is shown correctly

  Examples:
    | PageNumber | BulletType          | Application           |
    | 8          | complex graphic     | AOO                   |
    | 6          | indent graphic      | AOO                   |
    | 2          | default graphic     | MS office             |
    | 4          | customized graphic   | MS word 2003         |
    | 6          | multilevel graphic   | MS word 2003         |