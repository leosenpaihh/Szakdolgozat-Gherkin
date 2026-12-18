# Cluster: 189
# AI: GEMINI
# Tesztesetek száma: 7

# Source: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
Feature: Vertical Highlight Basic Emphasis Animation Effect support in AOO

  Scenario: Verify OOXML Vertical Highlight Basic Emphasis Animation Effect compatibility
    Given I have access to the sample document FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    Then I observe the Vertical Highlight effect
    When I open the document in AOO Impress
    Then the document opens successfully
    When I play the animation in AOO Impress by pressing F5
    Then the animation effect displays the same as in MS PowerPoint 2007

# Source: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
Feature: OOXML MS PowerPoint support for Grow Shrink Vertical Direction Huge Amount Emphasis Animation

Scenario: Check Grow Shrink Vertical Direction Huge Amount Basic Emphasis Animation Effect in AOO
  Given the user has access to the sample document FFCMS2007FFCSD_Animation_GrowShrink0140.pptx from the Apache SVN repository
  When the user opens the document in MS PowerPoint 2007
  And the user plays the presentation by pressing F5
  Then the animation effect matches the recorded behavior in FFCMS2007FFCSD_Animation_GrowShrink0140.avi
  When the user opens the document in AOO Impress
  Then the document should be opened successfully
  When the user plays the presentation in AOO Impress by pressing F5
  Then the animation effect displayed should be the same as in MS PowerPoint 2007

# Source: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
Feature: OOXML MS PowerPoint support for Grow/Shrink Vertical Direction Larger Amount Basic Emphasis Animation Effect

Scenario: Verify Grow/Shrink Vertical Direction Larger Amount animation in AOO Impress
Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0130.pptx is retrieved from the Apache SVN repository
When I open the document in AOO Impress
Then it should be opened successfully
And playing the animation by pressing F5 should display the same effect as seen in MS PowerPoint 2007

# Source: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
Feature: Animation Emphasis Basic Grow Shrink Vertical Direction Tiny Amount Effect

Scenario: Check OOXML(MS PowerPoint) support with feature Grow/Shrink Vertical Direction Tiny Amount Basic Emphasis Animation Effect in AOO
  Given I have access to the sample document FFCMS2007FFCSD_Animation_GrowShrink0120.pptx from the Apache OpenOffice test data repository
  When I open the document in MS PowerPoint 2007 and play the animation
  Then I observe the animation effect as shown in FFCMS2007FFCSD_Animation_GrowShrink0120.avi
  And I open the document in AOO
  Then the document opens successfully
  When I play the animation in AOO Impress
  Then the animation display matches the output from MS PowerPoint

# Source: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
Feature: OOXML MS PowerPoint support for Grow Shrink Vertical Direction Smaller Amount Basic Emphasis Animation Effect

Scenario: Verify Grow Shrink Vertical Direction Smaller Amount Basic Emphasis Animation Effect in AOO
Given a sample document FFCMS2007FFCSD_Animation_GrowShrink0110.pptx is available from the Apache OpenOffice test data repository
When the document is opened in AOO
Then the document should open successfully
And the animation effect should be displayed the same in AOO Impress as it is in MS PowerPoint 2007 when played

# Source: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html
Feature: OOXML MS PowerPoint support for Grow/Shrink Both Direction Tiny Amount Emphasis Animation

  Scenario: Check OOXML support with Grow/Shrink Both Direction Tiny Amount Basic Emphasis Animation Effect in AOO
    Given I have an apache.org account to access the sample document
    And the sample document FFCMS2007FFCSD_Animation_GrowShrink0010.pptx is located at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    Then I observe the animation effect as shown in FFCMS2007FFCSD_Animation_GrowShrink0010.avi
    When I open the document in AOO
    Then it can be opened successfully
    When I play the presentation in AOO using the main menu or F5
    Then it displays the same animation effect as seen in MS PowerPoint

# Source: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html
Feature: OOXML Animation Emphasis Basic Grow Shrink Vertical Direction Effect support

  Scenario: Check OOXML support with feature Grow/Shrink Vertical Direction Basic Emphasis Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_GrowShrink0150.pptx from the Apache OpenOffice test data repository
    When I open the document in MS PowerPoint 2007 and play the animation
    Then I observe the expected Grow/Shrink Vertical Direction effect
    When I open the document in AOO Impress
    Then it should open successfully
    And playing the animation in AOO Impress should display the same effect as in MS PowerPoint

