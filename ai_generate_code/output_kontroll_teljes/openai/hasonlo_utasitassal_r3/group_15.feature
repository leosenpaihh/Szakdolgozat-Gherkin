# Csoport: 15
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html

Feature: Export Symphony documents with graphic bullets to MS Word 2003

  Background:
    Given the purpose is the symphony document containing graphic bullets can be exported into MS Word 2003 correctly

  Scenario Outline: Exporting Symphony document with graphic bullets
    Given open the sample file <file>
    Then can open it and all bullets display well
    When <action>
    Then <expectation>
    And undo all previous steps
    And redo all previous steps
    Then undo/redo ok
    And save the sample file in *.doc type
    And reopen it with <reopen_application>
    Then can reopen it and all graphic bullet display well

  Examples:
    | file                                    | action                                                               | expectation                                               | reopen_application       |
    | AOOTest-248_Graphic_Bullet-Export-customized.html | go to page 4, insert some text between two line text which have customized graphic bullets | bullet will be added automatically beyond this text    | MS office 2003          |
    | AOOTest-250_Graphic_Bullet-Export-Indent.html      | go to page 6, insert some text between two line text with increase indent 22 times            | bullet will be added automatically beyond this text    | MS word 2003            |
    | AOOTest-251_Graphic_Bullet-Export-Multilevel.html   | go to page 6, insert some text between two line text with different level graphic bullet      | bullet will be added automatically beyond this text    | MS word 2003            |

  Scenario Outline: Modifying and deleting graphic bullets
    Given open the sample file <file>
    Then can open it and all bullets display well
    When <modify_action>
    Then <modify_expectation>
    When <delete_action>
    Then <delete_expectation>
    And undo all previous steps
    And redo all previous steps
    Then undo/redo ok
    And save the sample file in *.doc type
    And reopen it with <reopen_application>
    Then can reopen it and all graphic bullet display well

  Examples:
    | file                                    | modify_action                                                         | modify_expectation                                       | delete_action                                         | delete_expectation                                    | reopen_application       |
    | AOOTest-248_Graphic_Bullet-Export-customized.html | select some customized graphic bullet and modify it to other format graphic bullet | can modify it successfully                               | select some customized graphic bullet and delete it | can delete successfully                               | MS office 2003          |
    | AOOTest-250_Graphic_Bullet-Export-Indent.html      | select some graphic bullet with increase indent 2 times and modify it to other format graphic bullet | can modify it successfully                               | select some graphic bullet with increase indent 1 time and delete it | can delete successfully                               | MS word 2003            |
    | AOOTest-251_Graphic_Bullet-Export-Multilevel.html   | select some different level graphic bullet and modify it to other format graphic bullet | can modify it successfully                               | select some different level graphic bullet and delete it | can delete successfully                               | MS word 2003            |
