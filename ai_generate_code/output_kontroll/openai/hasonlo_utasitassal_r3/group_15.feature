# Csoport: 15
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html

Feature: Graphic Bullet Export to MS Word 2003

  Background: 
    Given the purpose is the Symphony document containing graphic bullets can be exported into MS Word 2003 correctly.

  Scenario Outline: Export customized graphic bullets to MS Word 2003
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                             | expected_result                                       |
      | open the sample file in Symphony, and check all bullets                                           | can open it and all bullets display correctly.       |
      | go to page 4, insert some text between two line text which have customized graphic bullets.       | bullet will be added automatically beyond this text. |
      | select some customized graphic bullet and modify it to other format graphic bullet                | can modify it successfully                           |
      | select some customized graphic bullet and delete it                                              | can delete successfully                              |
      | undo all previous steps, then redo all previous steps                                            | undo/redo ok                                        |
      | save the sample file in *.doc type, then reopen it with MS Office 2003                           | can reopen it and all graphic bullet display well.   |
      | close the sample file, then reopen it with Symphony                                               | can reopen it and all graphic bullet display well.   |

  Scenario Outline: Export indented graphic bullets to MS Word 2003
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                             | expected_result                                       |
      | open the sample file with Symphony                                                                 | can open it and all bullets display well             |
      | go to page 6, insert some text between two line text with increase indent 22 times               | bullet will be added automatically beyond this text. |
      | select some graphic bullet with increase indent 2 times and modify it to other format graphic bullet | can modify it successfully                           |
      | select some graphic bullet with increase indent 1 time and delete it                               | can delete successfully                              |
      | undo all previous steps, then redo all previous steps                                             | undo/redo ok                                        |
      | save the sample file in *.doc type, then reopen it with Symphony                                  | can reopen it and all graphic bullet display well.   |
      | close the sample file and reopen it with MS Word 2003                                             | can reopen it and all graphic bullet display well.   |

  Scenario Outline: Export multilevel graphic bullets to MS Word 2003
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                             | expected_result                                       |
      | open the sample file with AOO                                                                      | can open it and all bullets display well             |
      | go to page 6, insert some text between two line text with different level graphic bullet            | bullet will be added automatically beyond this text. |
      | select some different level graphic bullet and modify it to other format graphic bullet             | can modify it successfully                           |
      | select some different level graphic bullet and delete it                                           | can delete successfully                              |
      | undo all previous steps, then redo all previous steps                                             | undo/redo ok                                        |
      | save the sample file in *.doc type, then reopen it with AOO                                       | can reopen it and all graphic bullet display well.   |
      | close the sample file and reopen it with MS Word 2003                                             | can reopen it and all graphic bullet display well.   |
