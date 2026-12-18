# Csoport: 189
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: OOXML Animation Emphasis Effects Support in AOO

  Scenario: AOOTest-1914 Animation Emphasis Basic Vertical Highlight Effect
    Given the sample document FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx is available from svn
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or pressing F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1849 Animation Emphasis Basic Grow Shrink Vertical Direction Huge Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0140.pptx is available from svn
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or pressing F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1848 Animation Emphasis Basic Grow Shrink Vertical Direction Larger Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0130.pptx is available from svn
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or pressing F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1847 Animation Emphasis Basic Grow Shrink Vertical Direction Tiny Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0120.pptx is available from svn
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or pressing F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1845 Animation Emphasis Basic Grow Shrink Vertical Direction Smaller Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0110.pptx is available from svn
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or pressing F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1841 Animation Emphasis Basic Grow Shrink Both Direction Tiny Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0010.pptx is available from svn
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or pressing F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1850 Animation Emphasis Basic Grow Shrink Vertical Direction Effect
    Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0150.pptx is available from svn
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or pressing F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress
