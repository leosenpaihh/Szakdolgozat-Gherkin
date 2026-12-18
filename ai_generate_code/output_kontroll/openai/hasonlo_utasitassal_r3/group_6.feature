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

Feature: Verify OOXML (MS PowerPoint) Support for Basic Emphasis Animation Effects in AOO

  Background: 
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check <effect> Basic Emphasis Animation Effect 
    Given I open the sample document <document> in MS PowerPoint 2007
    When I play it using the main menu or press F5
    Then I see the animation effect displayed 
    And I open the same document in AOO
    And it opens successfully
    When I play it in AOO using the main menu or press F5
    Then it displays the same animation effect as in MS PowerPoint

  Examples:
    | effect        | document                                          |
    | Desaturate   | FFCMS2007FFCSD_Animation_Desaturate0010.pptx   |
    | Darken       | FFCMS2007FFCSD_Animation_Darken0010.pptx       |
    | Lighten      | FFCMS2007FFCSD_Animation_Lighten0010.pptx      |
    | Pluse        | FFCMS2007FFCSD_Animation_FlashBulb0010.pptx    |
    | Blast        | FFCMS2007FFCSD_Animation_Blast0010.pptx        |
    | Blink        | FFCMS2007FFCSD_Animation_Blink0010.pptx        |
    | Complementary | FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx |
    | Fill Color   | FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx |
    | Line Color   | FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx |
    | Contrasting  | FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx |
    | Black Color Teeter | FFCMS2007FFCSD_Animation_Teeter0010.pptx |
    | Style Emphasis | FFCMS2007FFCSD_Animation_70.pptx               |
    | Wave         | FFCMS2007FFCSD_Animation_75.pptx               |
    | Bold Reveal  | FFCMS2007FFCSD_Animation_65.pptx               |
    | Brush Color  | FFCMS2007FFCSD_Animation_35.pptx               |
    | Change Font Style | FFCMS2007FFCSD_Animation_25.pptx           |
    | Color Pluse  | FFCMS2007FFCSD_Animation_Flicker0010.pptx     |
    | Fold         | FFCMS2007FFCSD_Animation_Fold0010.pptx        |
    | Bold Flash   | FFCMS2007FFCSD_Animation_30.pptx               |
    | Change Font  | FFCMS2007FFCSD_Animation_10.pptx               |
    | Underline    | FFCMS2007FFCSD_Animation_40.pptx               |
    | Object Color  | FFCMS2007FFCSD_Animation_45.pptx                |
    | Font Color   | FFCMS2007FFCSD_Animation_15.pptx               |
    | Change Font Size | FFCMS2007FFCSD_Animation_20.pptx            |
    | Grow with Color | FFCMS2007FFCSD_Animation_55.pptx              |
    | Shimmer      | FFCMS2007FFCSD_Animation_60.pptx               |
    | Color Wave   | FFCMS2007FFCSD_Animation_50.pptx               |
