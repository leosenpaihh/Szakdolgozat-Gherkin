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

Feature: Check OOXML(MS PowerPoint) support with various Basic Emphasis Animation Effects in AOO

  Background:
    Given I need an apache.org account to get the sample document

  Scenario: Desaturate Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Desaturate0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Darken Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Darken0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Lighten Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Lighten0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Pluse Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_FlashBulb0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Blast Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Blast0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Blink Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Blink0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Complementary Color Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Fill Color Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Line Color Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Contrasting Color Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Black Color Teeter Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Teeter0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Style Emphasis Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 70.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Wave Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 75.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Bold Reveal Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 65.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Brush Color Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 35.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Change Font Style Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 25.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Color Pluse Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Flicker0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Fold Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Fold0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Bold Flash Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 30.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Change Font Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 10.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Underline Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 40.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Object Color Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 45.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Font Color Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 15.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Change Font Size Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 20.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Grow with Color Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 55.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Shimmer Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 60.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Color Wave Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ 50.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress
