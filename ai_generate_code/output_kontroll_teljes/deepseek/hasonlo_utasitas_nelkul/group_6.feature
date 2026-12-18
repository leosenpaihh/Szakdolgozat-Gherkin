# Csoport: 6
# Feltetel: hasonlo_utasitas_nelkul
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

Feature: OOXML Animation Emphasis Effects Support in AOO

  Scenario: AOOTest-1837 Animation Emphasis Basic Desaturate Effect
    Given the sample document FFCMS2007FFCSD_Animation_Desaturate0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1836 Animation Emphasis Basic Darken Effect
    Given the sample document FFCMS2007FFCSD_Animation_Darken0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-318 CoreFunctionData Filter Advance Filter
    Given the test case is marked as Manual importance
    Then the test focus and requirements are none

  Scenario: AOOTest-1851 Animation Emphasis Basic Lighten Effect
    Given the sample document FFCMS2007FFCSD_Animation_Lighten0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1838 Animation Emphasis Basic Pluse Effect
    Given the sample document FFCMS2007FFCSD_Animation_FlashBulb0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1819 Animation Emphasis Basic Blast Effect
    Given the sample document FFCMS2007FFCSD_Animation_Blast0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1820 Animation Emphasis Basic Blink Effect
    Given the sample document FFCMS2007FFCSD_Animation_Blink0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1821 Animation Emphasis Basic Complementary Color Effect
    Given the sample document FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1822 Animation Emphasis Basic Fill Color Effect
    Given the sample document FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1823 Animation Emphasis Basic Line Color Effect
    Given the sample document FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1824 Animation Emphasis Basic Contrasting Color Effect
    Given the sample document FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1910 Animation Emphasis Basic Black Color Teeter Effect
    Given the sample document FFCMS2007FFCSD_Animation_Teeter0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1817 Animation Emphasis Basic Style Emphasis Effect
    Given the sample document FFCMS2007FFCSD_Animation_70.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1818 Animation Emphasis Basic Wave Effect
    Given the sample document FFCMS2007FFCSD_Animation_75.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1802 Animation Emphasis Basic Bold Reveal Effect
    Given the sample document FFCMS2007FFCSD_Animation_65.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1785 Animation Emphasis Basic Brush Color Effect
    Given the sample document FFCMS2007FFCSD_Animation_35.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1779 Animation Emphasis Basic Change Font Style Effect
    Given the sample document FFCMS2007FFCSD_Animation_25.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
    And the test case is marked as Manual importance

  Scenario: AOOTest-1839 Animation Emphasis Basic Color Pluse Effect
    Given the sample document FFCMS2007FFCSD_Animation_Flicker0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1840 Animation Emphasis Basic Fold Effect
    Given the sample document FFCMS2007FFCSD_Animation_Fold0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1784 Animation Emphasis Basic Bold Flash Effect
    Given the sample document FFCMS2007FFCSD_Animation_30.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
    And the test case is marked as Manual importance

  Scenario: AOOTest-1778 Animation Emphasis Basic Change Font Effect
    Given the sample document FFCMS2007FFCSD_Animation_10.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
    And the test case is marked as Manual importance

  Scenario: AOOTest-1786 Animation Emphasis Basic Underline Effect
    Given the sample document FFCMS2007FFCSD_Animation_40.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1787 Animation Emphasis Basic Object Color Effect
    Given the sample document FFCMS2007FFCSD_Animation_45.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1777 Animation Emphasis Basic Font Color Effect
    Given the sample document FFCMS2007FFCSD_Animation_15.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
    And the test case is marked as Manual importance

  Scenario: AOOTest-1771 Animation Emphasis Basic Change Font Size Effect
    Given the sample document FFCMS2007FFCSD_Animation_20.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
    And the test case is marked as Manual importance

  Scenario: AOOTest-1789 Animation Emphasis Basic Grow with Color Effect
    Given the sample document FFCMS2007FFCSD_Animation_55.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-178 PureText Bold Italic
    Given the sample document FFCMS2007FFCSD_Animation_55.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1790 Animation Emphasis Basic Shimmer Effect
    Given the sample document FFCMS2007FFCSD_Animation_60.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1788 Animation Emphasis Basic Color Wave Effect
    Given the sample document FFCMS2007FFCSD_Animation_50.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
