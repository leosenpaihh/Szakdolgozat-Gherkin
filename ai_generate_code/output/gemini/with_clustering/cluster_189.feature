# Cluster: 189
# AI: GEMINI
# Tesztesetek száma: 7

Feature: OOXML Animation Emphasis Support in AOO

  Background:
    Given I have an apache.org account to access the SVN sample documents

  Scenario Outline: Verify OOXML Basic Emphasis Animation Effect in AOO Impress
    Given I open the sample document "<DocumentName>" from the SVN repository
    When I play the presentation in MS PowerPoint 2007
    And I open the same document in AOO Impress
    And I play the presentation in AOO Impress
    Then the animation effect should be displayed the same between MS PowerPoint and AOO Impress

    Examples:
      | DocumentName                                  |
      | FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx  |
      | FFCMS2007FFCSD_Animation_GrowShrink0130.pptx  |
      | FFCMS2007FFCSD_Animation_GrowShrink0120.pptx  |
      | FFCMS2007FFCSD_Animation_GrowShrink0110.pptx  |
      | FFCMS2007FFCSD_Animation_GrowShrink0010.pptx  |
      | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx  |