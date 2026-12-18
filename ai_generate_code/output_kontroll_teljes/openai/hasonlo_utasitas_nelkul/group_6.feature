# Csoport: 6
# Feltetel: hasonlo_utasitas_nelkul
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

Feature: OOXML(MS PowerPoint) support for Basic Emphasis Animation Effects in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Verify <effect> Basic Emphasis Animation Effect in AOO
    When I open the sample document <sample_document> in MS PowerPoint 2007
    And I play it using the main menu (or press F5)
    Then I should see the animation effect as displayed in <screenshot>
    When I open it in AOO
    Then it can be opened successfully
    When I play it using the main menu (or press F5)
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Examples:
    | effect                         | sample_document                                           | screenshot                                           |
    | Desaturate                    | FFCMS2007FFCSD_Animation_Desaturate0010.pptx          | FFCMS2007FFCSD_Animation_Desaturate0010.png       |
    | Darken                        | FFCMS2007FFCSD_Animation_Darken0010.pptx              | FFCMS2007FFCSD_Animation_Darken0010.png           |
    | Lighten                       | FFCMS2007FFCSD_Animation_Lighten0010.pptx             | FFCMS2007FFCSD_Animation_Lighten0010.avi          |
    | Pluse                         | FFCMS2007FFCSD_Animation_FlashBulb0010.pptx           | FFCMS2007FFCSD_Animation_FlashBulb0010.avi        |
    | Blast                         | FFCMS2007FFCSD_Animation_Blast0010.pptx               | FFCMS2007FFCSD_Animation_Blast0010.png            |
    | Blink                         | FFCMS2007FFCSD_Animation_Blink0010.pptx               | FFCMS2007FFCSD_Animation_Blink0010.avi            |
    | Complementary Color           | FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx  | FFCMS2007FFCSD_Animation_ComplementaryColor0010.png|
    | Fill Color                    | FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx     | FFCMS2007FFCSD_Animation_ChangeFillColor0010.png  |
    | Line Color                    | FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx     | FFCMS2007FFCSD_Animation_ChangeLineColor0020.avi  |
    | Contrasting Color             | FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx    | FFCMS2007FFCSD_Animation_ContrastingColor0010.png  |
    | Black Color Teeter            | FFCMS2007FFCSD_Animation_Teeter0010.pptx               | FFCMS2007FFCSD_Animation_Teeter0010.avi            |
    | Style Emphasis                | FFCMS2007FFCSD_Animation_70.pptx                       | FFCMS2007FFCSD_Animation_70.avi                    |
    | Wave                          | FFCMS2007FFCSD_Animation_75.pptx                       | FFCMS2007FFCSD_Animation_75.png                    |
    | Bold Reveal                   | FFCMS2007FFCSD_Animation_65.pptx                       | FFCMS2007FFCSD_Animation_65.png                    |
    | Brush Color                   | FFCMS2007FFCSD_Animation_35.pptx                       | FFCMS2007FFCSD_Animation_35.png                    |
    | Change Font Style             | FFCMS2007FFCSD_Animation_25.pptx                       | FFCMS2007FFCSD_Animation_25.jpg                    |
    | Color Pluse                   | FFCMS2007FFCSD_Animation_Flicker0010.pptx              | FFCMS2007FFCSD_Animation_Flicker0010.png           |
    | Fold                          | FFCMS2007FFCSD_Animation_Fold0010.pptx                 | FFCMS2007FFCSD_Animation_Fold0010.avi              |
    | Bold Flash                    | FFCMS2007FFCSD_Animation_30.pptx                       | FFCMS2007FFCSD_Animation_30.png                    |
    | Change Font                   | FFCMS2007FFCSD_Animation_10.pptx                       | FFCMS2007FFCSD_Animation_10.png                    |
    | Underline                     | FFCMS2007FFCSD_Animation_40.pptx                       | FFCMS2007FFCSD_Animation_40.png                    |
    | Object Color                  | FFCMS2007FFCSD_Animation_45.pptx                       | FFCMS2007FFCSD_Animation_45.png                    |
    | Font Color                    | FFCMS2007FFCSD_Animation_15.pptx                       | FFCMS2007FFCSD_Animation_15.png                    |
    | Change Font Size              | FFCMS2007FFCSD_Animation_20.pptx                       | FFCMS2007FFCSD_Animation_20.jpg                    |
    | Grow with Color               | FFCMS2007FFCSD_Animation_55.pptx                       | FFCMS2007FFCSD_Animation_55.png                    |
    | Shimmer                       | FFCMS2007FFCSD_Animation_60.pptx                       | FFCMS2007FFCSD_Animation_60.png                    |
    | Color Wave                    | FFCMS2007FFCSD_Animation_50.pptx                       | FFCMS2007FFCSD_Animation_50.png                    |
