# Csoport: 134
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html

Feature: Export Graphic Bullets to MS Word 2003 

  Background: 
    Given a new writer document is created 

  Scenario Outline: Export graphic bullets correctly 
    When <action> 
    Then <expected_result> 

  Examples: 
    | action                                                                                                                                                             | expected_result                                                                     |
    | Create several paragraphs, apply bullets from toolbar "Bullets On/Off", and promote paragraphs to different levels (at least 4 levels)                         | The document, paragraphs, bullets can be successfully created                       |
    | Select paragraphs at different levels, change their default bullets to different graphic bullets from right-click->Numbering/Bullets... and switch to graphic tab. | Different graphic bullets are correctly applied to paragraphs at different levels    |
    | Insert a new paragraph between two paragraphs which have level 2 graphic bullets.                                                                                   | Bullet will be added automatically beyond this text                                 |
    | Select a level 3 graphic bullet and modify it to another format graphic bullet.                                                                                     | Can modify it successfully                                                           |
    | Select a level 4 graphic bullet and delete it.                                                                                                                     | Can delete successfully                                                               |
    | Promote 2 times on a level 2 graphic bullet from toolbar 'Promote' and demote 2 times on a level 4 graphic bullet from toolbar 'Demote'                          | Level 2 graphic bullets will be the same as level 4 graphic bullets.                |
    | Undo all previous steps, then redo all previous steps.                                                                                                            | Undo/redo ok                                                                       |
    | Save the sample file to *.odt format, reload, then save to *.doc format, reload again.                                                                           | Both formats can be opened and all graphic bullets display well.                    |
    | Close the sample file and reopen it with MS Word 2003.                                                                                                           | Can reopen it and all graphic bullets display well.                                 |
