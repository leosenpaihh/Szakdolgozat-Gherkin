# Csoport: 6
# Feltetel: hasonlo_utasitassal_r3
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

Feature: OOXML Animation Emphasis Basic Effects Support in AOO

  Background:
    Given an apache.org account is available to access sample documents

  Scenario Outline: Verify OOXML emphasis animation effect support
    Given the sample document "<document>" from "<svn_path>" is opened in MS PowerPoint 2007
    And the animation effect is played in MS PowerPoint 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document                                              | svn_path                                                                                      |
      | FFCMS2007FFCSD_Animation_Desaturate0010.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Darken0010.pptx             | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Lighten0010.pptx            | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_FlashBulb0010.pptx          | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Blast0010.pptx              | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Blink0010.pptx              | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx   | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Teeter0010.pptx             | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_70.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_75.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_65.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_35.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_25.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Flicker0010.pptx           | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Fold0010.pptx              | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_30.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_10.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_40.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_45.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_15.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_20.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_55.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_60.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_50.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |

  Scenario: Verify core function data advance filter test
    Given the test is marked as manual
    And the importance and test focus fields are recorded
    Then the feature first available release and testsuite set fields are recorded
    And the requirements field contains None
