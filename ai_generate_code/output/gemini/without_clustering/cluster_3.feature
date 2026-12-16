# Cluster: 3
# AI: GEMINI
# Tesztesetek száma: 6

# Source: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
Feature: OOXML MS PowerPoint support for 75% Amount Transparency Basic Emphasis Animation Effect

Scenario: Verify 75% Amount Transparency Basic Emphasis Animation Effect in AOO
Given I have an apache.org account to access the test data
And I have the sample document FFCMS2007FFCSD_Animation_Transparency0030.pptx from the SVN repository
When I open the document in MS PowerPoint 2007
And I play the animation
Then I see the expected animation effect as shown in the reference video
When I open the document in AOO Impress
Then it is opened successfully
And the animation displayed in AOO Impress matches the animation in MS PowerPoint when played

# Source: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature 100% Amount Transparency Basic Emphasis Animation Effect in AOO

  Scenario: Verify 100% Amount Transparency Basic Emphasis Animation Effect compatibility
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Transparency0040.pptx from the SVN repository
    When I open the document in MS PowerPoint 2007 and play the animation
    Then the animation effect should be observed as per the reference video
    And I open the same document in AOO Impress
    Then the document should be opened successfully
    When I play the animation in AOO Impress
    Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
Feature: OOXML MS PowerPoint support for Style Emphasis Basic Animation Effect

  Scenario: Verify Style Emphasis Basic Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open the same document in AOO Impress
    And I play the animation in AOO Impress by pressing F5
    Then the animation effect should be displayed consistently between MS PowerPoint 2007 and AOO Impress

# Source: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
Feature: OOXML MS PowerPoint support for 50% Amount Transparency Basic Emphasis Animation Effect

  Scenario: Check AOO support for 50% Amount Transparency Basic Emphasis Animation Effect in OOXML
    Given the user has access to the sample document FFCMS2007FFCSD_Animation_Transparency0020.pptx from the Apache OpenOffice test repository
    And the user has verified the animation effect in MS PowerPoint 2007 by playing the presentation
    When the user opens the sample document in AOO Impress
    Then the document should be opened successfully
    When the user plays the presentation in AOO Impress
    Then the animation effect should display the same as it does in MS PowerPoint

# Source: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature 25% Amount Transparency Basic Emphasis Animation Effect in AOO

  Scenario: Verify 25% Amount Transparency Basic Emphasis Animation Effect compatibility
    Given I have access to the apache.org account
    And I have downloaded the sample document FFCMS2007FFCSD_Animation_Transparency0010.pptx from svn
    When I open the document in MS PowerPoint 2007
    And I play the animation
    And I open the same document in AOO Impress
    And I play the animation in AOO Impress
    Then the document opens successfully in AOO
    And the animation effect displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
Feature: OOXML MS PowerPoint support for Red Color Teeter Basic Emphasis Animation Effect

  Scenario: Check OOXML support with feature Red Color Teeter Basic Emphasis Animation Effect in AOO
    Given I have an apache.org account to access the sample document
    And I have downloaded the sample document FFCMS2007FFCSD_Animation_Teeter0020.pptx from svn
    When I open the document in AOO
    Then it should be opened successfully
    And playing the animation via main menu or F5 should display the same effect as in MS PowerPoint 2007

