# Cluster: 38
# AI: DEEPSEEK
# Tesztesetek száma: 7

Feature: OOXML MS PowerPoint entrance animation effect support in AOO

  Background:
    Given an apache.org account is available to get sample documents

  Scenario Outline: Verify entrance animation effects from MS PowerPoint 2007 in AOO Impress
    Given the sample document "<document>" from svn "<svn_path>" in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5 in MS PowerPoint 2007 and observed (see attached "<avi_file>")
    When the sample document "<document>" is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5, it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document                                        | svn_path                                                                                    | avi_file                                        |
      | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Checkerboard0020.avi   |
      | FFCMS2007FFCSD_Animation_Ascend0010.pptx       | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Ascend0010.avi         |
      | FFCMS2007FFCSD_Animation_Descend0010.pptx      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Descend0010.avi        |
      | FFFCMS2007FFCSD_Animation_Crawl0040.pptx       | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Crawl0040.avi          |
      | FFCMS2007FFCSD_Animation_Blinds0010.pptx      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Blinds0010.avi         |
      | FFCMS2007FFCSD_Animation_Crawl0010.pptx       | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Crawl0010.avi          |
      | FFCMS2007FFCSD_Animation_Blinds0020.pptx      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Blinds0020.avi         |