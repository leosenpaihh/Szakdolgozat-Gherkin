# Cluster: 89
# AI: DEEPSEEK
# Tesztesetek száma: 34

Feature: OOXML MS PowerPoint Entrance Animation Effects Support in AOO

  Background:
    Given an apache.org account is available to obtain sample documents

  Scenario Outline: Verify entrance animation effects in AOO Impress
    Given the sample document "<document>" from SVN path "<svn_path>"
    When the document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document                                                  | svn_path                                                                                              |
      | FFCMS2007FFCSD_Animation_90.pptx                          | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Appear0010.pptx                  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx           | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Boomerang0010.pptx               | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Bounce0010.pptx                  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Box0010.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Box0020.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Checkerboard0010.pptx            | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Expand0010.pptx                  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Circle0010.pptx                  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Fly0060.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Fly0050.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Fly0040.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Fly0030.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Fly0020.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Fly0010.pptx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Float0010.pptx                   | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Circle0020.pptx                  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_FlashOnce0010.pptx               | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_FadedZoom0010.pptx               | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx             | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Fade0010.pptx                    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Flip0010.pptx                    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Diamond0020.pptx                 | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_EaseIn0010.pptx                  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Compress0010.pptx                | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFFCMS2007FFCSD_Animation_Crawl0020.pptx                  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Crawl0030.pptx                   | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Credits0010.pptx                 | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Diamond0010.pptx                 | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Dissolve0010.pptx                | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_CurveUp0010.pptx                 | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |