# Csoport: 6
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-1837_Animation-Emphasis-Basic-Desaturate_Effect.html
# Teszt: AOOTest-1836_Animation-Emphasis-Basic-Darken_Effect.html
# Teszt: AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
# Teszt: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
# Teszt: AOOTest-1819_Animation-Emphasis-Basic-Blast_Effect.html
# Teszt: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html
# Teszt: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html
# Teszt: AOOTest-1822_Animation-Emphasis-Basic-Fill_Color_Effect.html
# Teszt: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
# Teszt: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
# Teszt: AOOTest-1910_Animation-Emphasis-Basic-Black_Color_Teeter_Effect.html
# Teszt: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
# Teszt: AOOTest-1818_Animation-Emphasis-Basic-Wave_Effect.html
# Teszt: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html
# Teszt: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html
# Teszt: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html
# Teszt: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html
# Teszt: AOOTest-1840_Animation-Emphasis-Basic-Fold_Effect.html
# Teszt: AOOTest-1784_Animation-Emphasis-Basic-Bold_Flash_Effect.html
# Teszt: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html
# Teszt: AOOTest-1786_Animation-Emphasis-Basic-Underline_Effect.html
# Teszt: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html
# Teszt: AOOTest-1777_Animation-Emphasis-Basic-Font_Color_Effect.html
# Teszt: AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect.html
# Teszt: AOOTest-1789_Animation-Emphasis-Basic-Grow_with_Color_Effect.html
# Teszt: AOOTest-178_PureText-Bold,Italic.html
# Teszt: AOOTest-1790_Animation-Emphasis-Basic-Shimmer_Effect.html
# Teszt: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html

Feature: OOXML(MS PowerPoint) Animation Effects Support in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario Outline: Check OOXML(MS PowerPoint) support for animation effect
    When Open the sample document "<document>" in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Examples:
    | document                                                |
    | FFCMS2007FFCSD_Animation_Desaturate0010.pptx          |
    | FFCMS2007FFCSD_Animation_Darken0010.pptx               |
    | FFCMS2007FFCSD_Animation_Lighten0010.pptx              |
    | FFCMS2007FFCSD_Animation_FlashBulb0010.pptx            |
    | FFCMS2007FFCSD_Animation_Blast0010.pptx                |
    | FFCMS2007FFCSD_Animation_Blink0010.pptx                |
    | FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx   |
    | FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx      |
    | FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx      |
    | FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx     |
    | FFCMS2007FFCSD_Animation_Teeter0010.pptx                |
    | FFCMS2007FFCSD_Animation_70.pptx                        |
    | FFCMS2007FFCSD_Animation_75.pptx                        |
    | FFCMS2007FFCSD_Animation_65.pptx                        |
    | FFCMS2007FFCSD_Animation_35.pptx                        |
    | FFCMS2007FFCSD_Animation_25.pptx                        |
    | FFCMS2007FFCSD_Animation_Flicker0010.pptx              |
    | FFCMS2007FFCSD_Animation_Fold0010.pptx                  |
    | FFCMS2007FFCSD_Animation_30.pptx                        |
    | FFCMS2007FFCSD_Animation_10.pptx                        |
    | FFCMS2007FFCSD_Animation_40.pptx                        |
    | FFCMS2007FFCSD_Animation_45.pptx                        |
    | FFCMS2007FFCSD_Animation_15.pptx                        |
    | FFCMS2007FFCSD_Animation_20.pptx                        |
    | FFCMS2007FFCSD_Animation_55.pptx                        |
    | FFCMS2007FFCSD_Animation_60.pptx                        |
    | FFCMS2007FFCSD_Animation_50.pptx                        |
