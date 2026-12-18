# Csoport: 13
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html
# Teszt: AOOTest-1895_Comments_numbering.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-1809_Font_name.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html
# Teszt: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-78_TOCSettings-ExtraContent.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html
# Teszt: AOOTest-1777_Animation-Emphasis-Basic-Font_Color_Effect.html
# Teszt: AOOTest-1981_Animation-Extrance-Shape_In_Direction_Diamond_Shape_Effect.html
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-1790_Animation-Emphasis-Basic-Shimmer_Effect.html
# Teszt: AOOTest-1877_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Effect.html
# Teszt: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-1783_Character_border.html
# Teszt: AOOTest-1991_20131205_Animation-Extrance-Ease_in_Effect.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html
# Teszt: AOOTest-1765_Create_Table_in_Design_View.html

Feature: AOO Document Features

  Scenario Outline: Export Graphic Bullets to MS Word
    Given the purpose is the symphony document containing graphic bullets can be exported into MS word 2003 correctly
    When I <action> and <description>
    Then <expected_result>

    Examples:
      | action                                                | description                                                                | expected_result                                                |
      | open the sample file with AOO                        | can open it and all bullets display well                                   |                                                                  |
      | go to page 6, insert some text between two lines     | bullet will be added automatically beyond this text                       |                                                                  |
      | select some different level graphic bullet and modify | can modify it successfully                                                  |                                                                  |
      | select some different level graphic bullet and delete | can delete successfully                                                    |                                                                  |
      | undo all previous steps, then redo all previous steps| undo/redo ok                                                             |                                                                  |
      | save the sample file in *.doc type, then reopen      | can reopen it and all graphic bullet display well.                        |                                                                  |
      | close the sample file and reopen it with MS Word 2003| can reopen it and all graphic bullet display well.                        |                                                                  |

  Scenario Outline: Comments Numbering in AOO
    Given Check OOXML(MS Word) support with feature Comments (numbering), in AOO
    When I <action> and <description>
    Then <expected_result>

    Examples:
      | action                                                              | description                                              | expected_result                                   |
      | Open the sample document FFCMS2007FFCSW_Comment_numbering0000.docx| from svn in MS Word 2007                               |                                                      |
      | Open it in AOO                                                     | It can be opened successfully                           |                                                      |
      | Check the bullet text in comments between step 1 and step 2       | It displays the same between MS Word and AOO Writer    |                                                      |

  Scenario Outline: Data Subtotals Recalculates When Source Data Changed
    Given I launch the application and create a new spreadsheet document
    When I <action> and <description>
    Then <expected_result>

    Examples:
      | action                                                           | description                                           | expected_result                                                              |
      | insert some data for Subtotals                                   | 'BS 20 4 B Elle, BS 20 6 C Sweet...'                 |                                                                          |
      | select the cell range to calculate subtotals                    | The contents in the first row will be regarded as column labels |                                                                       |
      | Click 'Data-) Subtotals'                                        | The 'Subtotal' dialog appears                          |                                                                      |
      | In the 'Group by' combo box select a column label                |                                                        |                                                                       |
      | In the 'Calculate subtotals for' box select a checkbox           |                                                        |                                                                       |
      | In the 'Use function' box, select a function                     |                                                        |                                                                       |
      | Click 'OK' button                                                | The subtotal result is displayed in hierarchy         |                                                                       |
      | Change the values in some source data cells                      | The subtotal results will be recalculated and refreshed after that. |                                                                  |

  Scenario Outline: Animation Emphasis Effects in AOO
    Given Check OOXML(MS PowerPoint) support with feature <feature> in AOO
    When I <action> and <description>
    Then <expected_result>

    Examples:
      | feature                                                   | action                                                                  | description                                                  | expected_result                                   |
      | Style Emphasis Basic Emphasis Animation Effect            | Open the sample document FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx| in MS PowerPoint 2007, Play it by main menu (or press F5) | It displays the same between MS PowerPoint and AOO Impress |
      | Grow/Shrink Vertical Direction Smaller Amount Basic Emphasis | Open the sample document FFCMS2007FFCSD_Animation_GrowShrink0110.pptx   | in MS PowerPoint 2007, Play it by main menu (or press F5) | It displays the same between MS PowerPoint and AOO Impress |
      | Font Color Basic Emphasis Animation Effect                 | Open the sample document FFCMS2007FFCSD_Animation_15.pptx               | in MS PowerPoint 2007, Play it by main menu (or press F5) | It displays the same between MS PowerPoint and AOO Impress |
      | Ease in Effect Extrance Animation Effect                  | Open the sample document FFCMS2007FFCSD_Animation_EaseIn0010.pptx     | in MS PowerPoint 2007, Play it by main menu (or press F5) | It displays the same between MS PowerPoint and AOO Impress |

  Scenario Outline: Table of Contents Features
    Given I create a new text document
    When I <action> and <description>
    Then <expected_result>

    Examples:
      | action                                                    | description                                            | expected_result                                       |
      | Input 3 paragraphs, apply Heading 1-3 style to them    |                                                       |                                                      |
      | Select menu Insert-)Indexes and Tables-)Indexes and Tables in Entries tab, select Level 1 | Indexes and Tables dialog pops up                 |                                                      |
      | Click T button in Structure, change Fill character to _ | TOC is inserted, tab stop becomes _                |                                                      |
      | Edit the TOC, select Entries tab, apply other style to the buttons of structures | Successfully                                      |                                                      |
      | Input 10 paragraphs, apply Heading 1-10 style to them  |                                                       |                                                      |
      | Select menu Insert-)Indexes and Tables                 | Indexes and Tables dialog pops up                    |                                                      |
      | Input a title for TOC, select Table of Contents from Type combo box | TOC inserted, 10 levels and you can modify the text of the TOC |                                                      |
      | Reopen Indexes and Tables dialog by editing the TOC, check on Protected against manual changes, set Evaluate to level 5 | You could not modify the TOC content.           |                                                      |

  Scenario Outline: Font Name Support in AOO
    Given Check OOXML(MS Word) support with feature Font name, in AOO
    When I <action> and <description>
    Then <expected_result>

    Examples:
      | action                                                               | description                                             | expected_result                                   |
      | Open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx| in MS Word 2007                                        |                                                      |
      | Open it in AOO                                                      | It can be opened successfully                            |                                                      |
      | Check the following character styles in step 1 and step 2           | It displays the same between MS Word and AOO Writer    |                                                      |

  Scenario Outline: Manual Breaks in AOO Writer
    Given I insert, delete line breaks
    When I <action> and <description>
    Then <expected_result>

    Examples:
      | action                                                               | description                                             | expected_result                                   |
      | Start AOO Writer                                                     | Start Successfully.                                    |                                                      |
      | Input some text with line break followed like "Line1" + [line break] | Input successfully, the document will look like:      |                                                      |
      | Move cursor on the end of a line, press Delete to delete the line break | Line break was deleted, string in the next line come to the end of the line ahead of it. |                                                      |
      | Save it as ODT file                                                 | line break can be inserted and deleted successfully.   |                                                      |
      | Save it as DOC file                                                | line break can be inserted and deleted successfully.    |                                                      |

  Scenario Outline: Character Border Support in AOO
    Given Check OOXML(MS Word) support with feature Character border, in AOO
    When I <action> and <description>
    Then <expected_result>

    Examples:
      | action                                                               | description                                             | expected_result                                   |
      | Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx| from svn in MS Word 2007                             |                                                      |
      | Open it in AOO                                                      | It can be opened successfully                            |                                                      |
      | Check the following character styles in step 1 and step 2           | It displays the same between MS Word and AOO Writer    |                                                      |
