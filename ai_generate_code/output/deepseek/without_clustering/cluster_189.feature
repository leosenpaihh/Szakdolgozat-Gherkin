# Cluster: 189
# AI: DEEPSEEK
# Tesztesetek száma: 7

# Source: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
Feature: Vertical Highlight Basic Emphasis Animation Effect in AOO

Scenario: Verify OOXML MS PowerPoint support for Vertical Highlight Basic Emphasis Animation Effect in AOO
Given an apache.org account is available to get the sample document
When open the sample document FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
And play it by main menu or press F5
Then see the animation effect as in the attached FFCMS2007FFCSD_Animation_VerticalGrow0010.avi
When open it in AOO
Then it can be opened successfully
When play it by main menu or press F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
Feature: AOOTest-1849 Animation Emphasis Basic Grow Shrink Vertical Direction Huge Amount Effect

  Scenario: Verify OOXML MS PowerPoint support for Grow/Shrink Vertical Direction Huge Amount Basic Emphasis Animation Effect in AOO

    Given apache.org account is available to get the sample document
    And the sample document FFCMS2007FFCSD_Animation_GrowShrink0140.pptx is obtained from svn
    When the sample document is opened in MS PowerPoint 2007
    And the presentation is played by main menu or by pressing F5
    Then the animation effect is observed as shown in the attached FFCMS2007FFCSD_Animation_GrowShrink0140.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or by pressing F5 in AOO
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
Feature: AOOTest-1848 Animation Emphasis Basic Grow Shrink Vertical Direction Larger Amount Effect

  Scenario: Verify Grow/Shrink Vertical Direction Larger Amount Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    And the sample document FFCMS2007FFCSD_Animation_GrowShrink0130.pptx is obtained from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
    When the sample document FFCMS2007FFCSD_Animation_GrowShrink0130.pptx is opened in MS PowerPoint 2007
    And it is played by main menu or by pressing F5
    Then the animation effect is observed as shown in the attached screenshot FFCMS2007FFCSD_Animation_GrowShrink0130.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
Feature: AOOTest-1847 Animation Emphasis Basic Grow Shrink Vertical Direction Tiny Amount Effect

  Scenario: Verify OOXML MS PowerPoint support for Grow/Shrink Vertical Direction Tiny Amount Basic Emphasis Animation Effect in AOO
    Given an apache.org account is needed to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_GrowShrink0120.pptx is opened from svn in MS PowerPoint 2007 and played by main menu or pressing F5 to see the animation effect
    And the same document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
Feature: AOOTest-1845 Animation Emphasis Basic Grow/Shrink Vertical Direction Smaller Amount Effect

  Scenario: Verify OOXML MS PowerPoint support with feature Grow/Shrink Vertical Direction Smaller Amount Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_GrowShrink0110.pptx is opened from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And it is played by main menu or by pressing F5
    Then the animation effect is seen as shown in the attached screenshot FFCMS2007FFCSD_Animation_GrowShrink0110.avi
    When it is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html
Feature: Animation Emphasis Basic Grow/Shrink Both Direction Tiny Amount Effect

Scenario: Verify OOXML support for Grow/Shrink Both Direction Tiny Amount Basic Emphasis Animation Effect
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_GrowShrink0010.pptx is opened in MS PowerPoint 2007 from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis)
And it is played by main menu or by pressing F5
Then the animation effect is observed as in the attached FFCMS2007FFCSD_Animation_GrowShrink0010.avi
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html
Feature: AOOTest-1850 Animation Emphasis Basic Grow/Shrink Vertical Direction Effect

  Scenario: Verify OOXML MS PowerPoint support for Grow/Shrink Vertical Direction Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    And the sample document FFCMS2007FFCSD_Animation_GrowShrink0150.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) is opened in MS PowerPoint 2007
    When the animation is played by main menu or by pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in the attached screenshot FFCMS2007FFCSD_Animation_GrowShrink0150.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or by pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

