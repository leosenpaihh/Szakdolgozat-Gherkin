# Cluster: 89
# AI: GEMINI
# Tesztesetek száma: 34

Feature: OOXML PowerPoint Animation Entrance Effect Compatibility

  Background:
    Given I have an Apache account to access test data
    And I have Microsoft PowerPoint 2007 installed
    And I have AOO Impress installed

  Scenario Outline: Verify animation entrance effects in AOO Impress
    Given I have the sample document "<filename>" from the SVN repository
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open the same document in AOO Impress
    Then I play the presentation in AOO Impress
    And the animation effect should be identical to the one in MS PowerPoint 2007

    Examples:
      | filename                                   |
      | FFCMS2007FFCSD_Animation_ 90.pptx          |
      | FFCMS2007FFCSD_Animation_Appear0010.pptx   |
      | FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx |
      | FFCMS2007FFCSD_Animation_Boomerang0010.pptx |
      | FFCMS2007FFCSD_Animation_Bounce0010.pptx   |
      | FFCMS2007FFCSD_Animation_Box0010.pptx      |
      | FFCMS2007FFCSD_Animation_Box0020.pptx      |
      | FFCMS2007FFCSD_Animation_Checkerboard0010.pptx |
      | FFCMS2007FFCSD_Animation_Expand0010.pptx   |
      | FFCMS2007FFCSD_Animation_Circle0010.pptx   |
      | FFCMS2007FFCSD_Animation_Fly0060.pptx      |
      | FFCMS2007FFCSD_Animation_Fly0050.pptx      |
      | FFCMS2007FFCSD_Animation_Fly0040.pptx      |
      | FFCMS2007FFCSD_Animation_Fly0030.pptx      |
      | FFCMS2007FFCSD_Animation_Fly0020.pptx      |
      | FFCMS2007FFCSD_Animation_Fly0010.pptx      |
      | FFCMS2007FFCSD_Animation_Float0010.pptx    |
      | FFCMS2007FFCSD_Animation_Circle0020.pptx   |
      | FFCMS2007FFCSD_Animation_FlashOnce0010.pptx |
      | FFCMS2007FFCSD_Animation_FadedZoom0010.pptx |
      | FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx |
      | FFCMS2007FFCSD_Animation_Fade0010.pptx     |
      | FFCMS2007FFCSD_Animation_Flip0010.pptx     |
      | FFCMS2007FFCSD_Animation_Diamond0020.pptx  |
      | FFCMS2007FFCSD_Animation_EaseIn0010.pptx   |
      | FFCMS2007FFCSD_Animation_Compress0010.pptx |
      | FFFCMS2007FFCSD_Animation_Crawl0020.pptx   |
      | FFCMS2007FFCSD_Animation_Crawl0030.pptx    |
      | FFCMS2007FFCSD_Animation_Credits0010.pptx  |
      | FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx |
      | FFCMS2007FFCSD_Animation_Diamond0010.pptx  |
      | FFCMS2007FFCSD_Animation_Dissolve0010.pptx |
      | FFCMS2007FFCSD_Animation_CurveUp0010.pptx  |