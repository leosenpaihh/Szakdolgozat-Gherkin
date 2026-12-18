# Csoport: 6
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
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

Feature: OOXML MS PowerPoint Emphasis Animation Effect Support in AOO

  Scenario Outline: Verify basic emphasis animation effects are supported and rendered correctly
    Given a sample PowerPoint document "<document>" from "<location>"
    When the document is opened in MS PowerPoint 2007
    And played by main menu or pressing F5
    Then the animation effect "<effect>" is displayed as shown in "<screenshot>"
    When the document is opened in AOO
    Then it can be opened successfully
    When played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document                                              | location                                                                                | effect                        | screenshot                                          |
      | FFCMS2007FFCSD_Animation_Desaturate0010.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Desaturate Basic Emphasis     | FFCMS2007FFCSD_Animation_Desaturate0010.png         |
      | FFCMS2007FFCSD_Animation_Darken0010.pptx             | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Darken Basic Emphasis         | FFCMS2007FFCSD_Animation_Darken0010.png             |
      | FFCMS2007FFCSD_Animation_Lighten0010.pptx            | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Lighten Basic Emphasis        | FFCMS2007FFCSD_Animation_Lighten0010.avi            |
      | FFCMS2007FFCSD_Animation_FlashBulb0010.pptx          | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Pluse Basic Emphasis          | FFCMS2007FFCSD_Animation_FlashBulb0010.avi          |
      | FFCMS2007FFCSD_Animation_Blast0010.pptx              | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Blast Basic Emphasis          | FFCMS2007FFCSD_Animation_Blast0010.png              |
      | FFCMS2007FFCSD_Animation_Blink0010.pptx              | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Blink Basic Emphasis          | FFCMS2007FFCSD_Animation_Blink0010.avi              |
      | FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Complementary Color Basic     | FFCMS2007FFCSD_Animation_ComplementaryColor0010.png |
      | FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Fill Color Basic              | FFCMS2007FFCSD_Animation_ChangeFillColor0010.png    |
      | FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Line Color Basic              | FFCMS2007FFCSD_Animation_ChangeLineColor0020.avi    |
      | FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx   | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Contrasting Color Basic       | FFCMS2007FFCSD_Animation_ContrastingColor0010.png   |
      | FFCMS2007FFCSD_Animation_Teeter0010.pptx             | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Black Color Teeter Basic      | FFCMS2007FFCSD_Animation_Teeter0010.avi             |
      | FFCMS2007FFCSD_Animation_ 70.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Style Emphasis Basic          | FFCMS2007FFCSD_Animation_70.avi                     |
      | FFCMS2007FFCSD_Animation_ 75.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Wave Basic Emphasis           | FFCMS2007FFCSD_Animation_75.png                     |
      | FFCMS2007FFCSD_Animation_ 65.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Bold Reveal Basic             | FFCMS2007FFCSD_Animation_65.png                     |
      | FFCMS2007FFCSD_Animation_ 35.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Brush Color Basic             | FFCMS2007FFCSD_Animation_35.png                     |
      | FFCMS2007FFCSD_Animation_ 25.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Change Font Style Basic       | FFCMS2007FFCSD_Animation_25.jpg                     |
      | FFCMS2007FFCSD_Animation_Flicker0010.pptx            | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Color Pluse Basic             | FFCMS2007FFCSD_Animation_Flicker0010.png            |
      | FFCMS2007FFCSD_Animation_Fold0010.pptx               | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Fold Basic Emphasis           | FFCMS2007FFCSD_Animation_Fold0010.avi               |
      | FFCMS2007FFCSD_Animation_ 30.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Bold Flash Basic              | FFCMS2007FFCSD_Animation_30.png                     |
      | FFCMS2007FFCSD_Animation_ 10.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Change Font Basic             | FFCMS2007FFCSD_Animation_10.png                     |
      | FFCMS2007FFCSD_Animation_ 40.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Underline Basic               | FFCMS2007FFCSD_Animation_40.png                     |
      | FFCMS2007FFCSD_Animation_ 45.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Object Color Basic            | FFCMS2007FFCSD_Animation_45.png                     |
      | FFCMS2007FFCSD_Animation_ 15.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Font Color Basic              | FFCMS2007FFCSD_Animation_15.png                     |
      | FFCMS2007FFCSD_Animation_ 20.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Change Font Size Basic        | FFCMS2007FFCSD_Animation_20.jpg                     |
      | FFCMS2007FFCSD_Animation_ 55.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Grow with Color Basic         | FFCMS2007FFCSD_Animation_55.png                     |
      | FFCMS2007FFCSD_Animation_ 60.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Shimmer Basic Emphasis        | FFCMS2007FFCSD_Animation_60.png                     |
      | FFCMS2007FFCSD_Animation_ 50.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | Color Wave Basic              | FFCMS2007FFCSD_Animation_50.png                     |
