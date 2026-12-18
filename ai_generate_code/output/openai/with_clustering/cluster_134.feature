# Cluster: 134
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Export Graphic Bullets to MS Word 2003

  Background: 
    Given a new writer document is created

  Scenario Outline: Exporting graphic bullets to MS Word 2003 format
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                         | expected_result                                         |
      | Create several paragraphs, apply bullets from toolbar "Bullets On/Off", and promote to levels | The document, paragraphs, bullets can be successfully created |
      | Select paragraphs at different levels, change bullets to different graphic bullets              | Different graphic bullets are correctly applied to paragraphs at different levels |
      | Insert a new paragraph between two paragraphs with graphic bullets                              | Graphic bullet will be added automatically beyond this text |
      | Modify a level 3 graphic bullet to another format graphic bullet                                | Can modify it successfully                          |
      | Delete a level 4 graphic bullet                                                                 | Can delete successfully                              |
      | Promote two times on a level 2 graphic bullet and demote two times on a level 4 graphic bullet | Level 2 graphic bullets will be the same as level 4 graphic bullets |
      | Undo all previous steps and then redo them                                                    | Undo/redone OK                                      |
      | Save the sample file to *.odt format, reload, then save to *.doc format, and reload again      | Both formats can be opened and all graphic bullets display well |
      | Close the sample file and reopen it with MS Word 2003                                         | Can reopen it and all graphic bullets display well   |