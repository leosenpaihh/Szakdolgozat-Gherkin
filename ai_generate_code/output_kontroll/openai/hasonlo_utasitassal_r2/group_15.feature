# Csoport: 15
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html

Feature: Export Symphony Document with Graphic Bullets to MS Word 2003

  Background: 
    Given the purpose is the symphony document containing graphic bullets can be exported into MS Word 2003 correctly

  Scenario Outline: Test graphic bullet functionality
    Given open the sample file <application>
    Then can open it and all bullets display correctly
    When go to page <page>, insert some text between two line text <text_action>
    Then bullet will be added automatically beyond this text
    When select some <bullet_type> bullet and modify it to other format graphic bullet
    Then can modify it successfully
    When select some <bullet_type> bullet and delete it
    Then can delete successfully
    When undo all previous steps and then redo all previous steps
    Then undo/redo ok
    When save the sample file in *.doc type, then reopen it with <reopen_application>
    Then can reopen it and all graphic bullet display well
    When close the sample file and reopen it with <final_application>
    Then can reopen it and all graphic bullet display well

  Examples:
    | application  | page | text_action                            | bullet_type                | reopen_application | final_application  |
    | Symphony     | 4    | insert some text between two line text | customized graphic bullet   | Symphony           | MS Word 2003      |
    | Symphony     | 6    | insert some text between two line text | graphic bullet with increase indent 2 times | Symphony           | MS Word 2003      |
    | AOO          | 6    | insert some text between two line text | different level graphic bullet | AOO                | MS Word 2003      |
