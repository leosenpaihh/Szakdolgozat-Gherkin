# Cluster: 89
# AI: OPENAI
# Tesztesetek száma: 34

Feature: OOXML (MS PowerPoint) Support for Various Animation Effects in AOO

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Check OOXML support for animation effects in AOO
    When the user opens the sample document "<sample_document>" in MS PowerPoint 2007
    And the user plays it using the main menu or presses F5
    Then the user should see the animation effect (see attached: "<attached_video>")
    When the user opens it in AOO
    Then it can be opened successfully
    When the user plays it using the main menu or presses F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Examples:
    | sample_document                                            | attached_video                                              |
    | FFCMS2007FFCSD_Animation_90.pptx                         | FFCMS2007FFCSD_Animation_90.avi                           |
    | FFCMS2007FFCSD_Animation_Appear0010.pptx                | FFCMS2007FFCSD_Animation_Appear0010.avi                  |
    | FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx         | FFCMS2007FFCSD_Animation_CenterRevolve0010.avi           |
    | FFCMS2007FFCSD_Animation_Boomerang0010.pptx             | FFCMS2007FFCSD_Animation_Boomerang0010.avi               |
    | FFCMS2007FFCSD_Animation_Bounce0010.pptx                | FFCMS2007FFCSD_Animation_Bounce0010.avi                  |
    | FFCMS2007FFCSD_Animation_Box0010.pptx                   | FFCMS2007FFCSD_Animation_Box0010.avi                     |
    | FFCMS2007FFCSD_Animation_Box0020.pptx                   | FFCMS2007FFCSD_Animation_Box0020.avi                     |
    | FFCMS2007FFCSD_Animation_Checkerboard0010.pptx          | FFCMS2007FFCSD_Animation_Checkerboard0010.avi            |
    | FFCMS2007FFCSD_Animation_Expand0010.pptx                | FFCMS2007FFCSD_Animation_Expand0010.avi                  |
    | FFCMS2007FFCSD_Animation_Circle0010.pptx                | FFCMS2007FFCSD_Animation_Circle0010.avi                  |
    | FFCMS2007FFCSD_Animation_Fly0060.pptx                   | FFCMS2007FFCSD_Animation_Fly0060.avi                     |
    | FFCMS2007FFCSD_Animation_Fly0050.pptx                   | FFCMS2007FFCSD_Animation_Fly0050.avi                     |
    | FFCMS2007FFCSD_Animation_Fly0040.pptx                   | FFCMS2007FFCSD_Animation_Fly0040.avi                     |
    | FFCMS2007FFCSD_Animation_Fly0030.pptx                   | FFCMS2007FFCSD_Animation_Fly0030.avi                     |
    | FFCMS2007FFCSD_Animation_Fly0020.pptx                   | FFCMS2007FFCSD_Animation_Fly0020.avi                     |
    | FFCMS2007FFCSD_Animation_Fly0010.pptx                   | FFCMS2007FFCSD_Animation_Fly0010.avi                     |
    | FFCMS2007FFCSD_Animation_Float0010.pptx                 | FFCMS2007FFCSD_Animation_Float0010.avi                   |
    | FFCMS2007FFCSD_Animation_Circle0020.pptx                | FFCMS2007FFCSD_Animation_Circle0020.avi                  |
    | FFCMS2007FFCSD_Animation_FlashOnce0010.pptx             | FFCMS2007FFCSD_Animation_FlashOnce0010.avi               |
    | FFCMS2007FFCSD_Animation_FadedZoom0010.pptx             | FFCMS2007FFCSD_Animation_FadedZoom0010.avi               |
    | FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx           | FFCMS2007FFCSD_Animation_FadedSwivel0010.avi             |
    | FFCMS2007FFCSD_Animation_Fade0010.pptx                  | FFCMS2007FFCSD_Animation_Fade0010.avi                    |
    | FFCMS2007FFCSD_Animation_Flip0010.pptx                  | FFCMS2007FFCSD_Animation_Flip0010.avi                    |
    | FFCMS2007FFCSD_Animation_Diamond0020.pptx               | FFCMS2007FFCSD_Animation_Diamond0020.avi                 |
    | FFCMS2007FFCSD_Animation_EaseIn0010.pptx                | FFCMS2007FFCSD_Animation_EaseIn0010.avi                  |
    | FFCMS2007FFCSD_Animation_Compress0010.pptx              | FFCMS2007FFCSD_Animation_Compress0010.avi                |
    | FFCMS2007FFCSD_Animation_Crawl0020.pptx                 | FFCMS2007FFCSD_Animation_Crawl0020.avi                   |
    | FFCMS2007FFCSD_Animation_Crawl0030.pptx                 | FFCMS2007FFCSD_Animation_Crawl0030.avi                   |
    | FFCMS2007FFCSD_Animation_Credits0010.pptx               | FFCMS2007FFCSD_Animation_Credits0010.avi                 |
    | FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx       | FFCMS2007FFCSD_Animation_ColorTypewriter0010.avi         |
    | FFCMS2007FFCSD_Animation_Diamond0010.pptx               | FFCMS2007FFCSD_Animation_Diamond0010.avi                 |
    | FFCMS2007FFCSD_Animation_Dissolve0010.pptx              | FFCMS2007FFCSD_Animation_Dissolve0010.avi                |
    | FFCMS2007FFCSD_Animation_CurveUp0010.pptx               | FFCMS2007FFCSD_Animation_CurveUp0010.avi                 |