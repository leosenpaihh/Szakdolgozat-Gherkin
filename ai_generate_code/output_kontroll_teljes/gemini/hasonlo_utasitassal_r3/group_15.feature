# Csoport: 15
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html

Feature: Graphic Bullet Export to MS Word

  Background:
    Given a Symphony document containing graphic bullets is opened

  Scenario Outline: Edit and export document with graphic bullets
    When I perform the following actions:
      | Action                                                                              |
      | <EditAction>                                                                        |
      | Modify a graphic bullet to a different format                                       |
      | Delete a graphic bullet                                                             |
      | Perform undo and redo on all previous actions                                       |
      | Save the document as a .doc file                                                    |
      | Reopen the document in <ApplicationA>                                               |
      | Close and reopen the document in <ApplicationB>                                     |
    Then the graphic bullets should display correctly after each step

    Examples:
      | EditAction                                                                             | ApplicationA | ApplicationB |
      | Insert text between two lines with customized graphic bullets at page 4                | MS Office 2003 | Symphony |
      | Insert text between two lines with increased indent 22 times at page 6                 | Symphony | MS Office 2003 |
      | Insert text between two lines with different level graphic bullets at page 6           | AOO | MS Office 2003 |
