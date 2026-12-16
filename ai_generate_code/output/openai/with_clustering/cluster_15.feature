# Cluster: 15
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Export customized graphic bullets to MS Word 2003

  Background: 
    Given the purpose is the symphony document containing graphic bullets can be exported into MS Word 2003 correctly
    
  Scenario Outline: Export graphic bullets and validate
    Given open the sample file <file> with <application>
    Then can open it and all bullets display <display_status>
    When go to page <page>, insert some text between two line text <insert_steps>
    Then bullet will be added automatically beyond this text
    When select some <bullet_type> bullet and modify it to other format graphic bullet
    Then can modify it successfully
    When select some <bullet_type> bullet and delete it
    Then can delete successfully
    When undo all previous steps. then redo all previous steps
    Then undo/redo ok
    When save the sample file in *.doc type, then reopen it with <application>
    Then can reopen it and all graphic bullet display <display_status>
    When close the sample file and reopen it with <reopen_application>
    Then can reopen it and all graphic bullet display <display_status>

  Examples:
    | file                               | application | display_status | page | insert_steps                                       | bullet_type        | reopen_application |
    | AOOTest-248_Graphic_Bullet-Export-customized.html | Symphony     | correctly      | 4    | some text between two line text                    | customized graphic  | Symphony           |
    | AOOTest-250_Graphic_Bullet-Export-Indent.html     | Symphony     | well           | 6    | text with increase indent 22 times                 | graphic bullet      | MS Word 2003      |
    | AOOTest-251_Graphic_Bullet-Export-Multilevel.html  | AOO          | well           | 6    | text with different level graphic bullet            | different level     | MS Word 2003      |