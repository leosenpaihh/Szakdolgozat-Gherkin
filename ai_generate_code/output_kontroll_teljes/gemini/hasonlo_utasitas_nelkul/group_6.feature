# Csoport: 6
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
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

Feature: Apache OpenOffice OOXML Animation Emphasis Support

  Background:
    Given I have an apache.org account to access the test data repository

  Scenario Outline: Verify Animation Emphasis effects in AOO
    Given I have downloaded the sample document "<document>" from the svn repository
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open the document in AOO Impress
    And I play the animation in AOO Impress
    Then the animation display should be the same as in MS PowerPoint

    Examples:
      | document |
      | FFCMS2007FFCSD_Animation_Desaturate0010.pptx |
      | FFCMS2007FFCSD_Animation_Darken0010.pptx |
      | FFCMS2007FFCSD_Animation_Lighten0010.pptx |
      | FFCMS2007FFCSD_Animation_FlashBulb0010.pptx |
      | FFCMS2007FFCSD_Animation_Blast0010.pptx |
      | FFCMS2007FFCSD_Animation_Blink0010.pptx |
      | FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx |
      | FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx |
      | FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx |
      | FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx |
      | FFCMS2007FFCSD_Animation_Teeter0010.pptx |
      | FFCMS2007FFCSD_Animation_ 70.pptx |
      | FFCMS2007FFCSD_Animation_ 75.pptx |
      | FFCMS2007FFCSD_Animation_ 65.pptx |
      | FFCMS2007FFCSD_Animation_ 35.pptx |
      | FFCMS2007FFCSD_Animation_ 25.pptx |
      | FFCMS2007FFCSD_Animation_Flicker0010.pptx |
      | FFCMS2007FFCSD_Animation_Fold0010.pptx |
      | FFCMS2007FFCSD_Animation_ 30.pptx |
      | FFCMS2007FFCSD_Animation_ 10.pptx |
      | FFCMS2007FFCSD_Animation_ 40.pptx |
      | FFCMS2007FFCSD_Animation_ 45.pptx |
      | FFCMS2007FFCSD_Animation_ 15.pptx |
      | FFCMS2007FFCSD_Animation_ 20.pptx |
      | FFCMS2007FFCSD_Animation_ 55.pptx |
      | FFCMS2007FFCSD_Animation_ 60.pptx |
      | FFCMS2007FFCSD_Animation_ 50.pptx |

  Scenario: Advanced Filter functionality check
    Given the core function filter exists
    When I apply the advance filter
    Then the filter should function correctly
