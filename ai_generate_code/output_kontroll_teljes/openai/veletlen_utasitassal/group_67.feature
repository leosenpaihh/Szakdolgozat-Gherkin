# Csoport: 67
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-2004_Animation-Extrance-Fly_In_From_Bottom-Right_Effect.html

Feature: Table of Content and Animation Effects

  Background:
    Given the user has a valid document

  Scenario Outline: Create Table of Content from Index marks
    When the user selects "<action>"
    Then "<result>"

    Examples:
      | action                                                                                                                       | result                                                        |
      | New a Text Document                                                                                                        |                                                              |
      | Input 3 paragraphs, create entries for paragraph 1*3 by Insert-)Indexes and Tables-)Entries, select Table of Content and Level |                                                              |
      | Select menu Insert-)Indexes and Tables-)Indexes and Tables-)Index/Table tab                                                  | Indexes and Tables dialog pops up                             |
      | Check off Index marks, OK                                                                                                   | TOC is inserted, paragraph 1*3 are not in the TOC          |
      | Reopen Indexes and Tables dialog by editing the TOC, check on Index marks, OK                                               | TOC is inserted, paragraph 1*3 are in the TOC               |

  Scenario Outline: Check OOXML support for Fly In From Bottom-Right Effect Animation
    When the user "<action>"
    Then "<result>"

    Examples:
      | action                                                                                                                        | result                                                        |
      | Opens the sample document FFCMS2007FFCSD_Animation_Fly0060.pptx from svn in MS PowerPoint 2007                            |                                                              |
      | Plays it by main menu (or press F5)                                                                                          | See animation effect                                           |
      | Opens it in AOO                                                                                                             | It can be opened successfully                                  |
      | Plays it by main menu (or press F5)                                                                                          | It displays same between MS PowerPoint and AOO Impress        |
