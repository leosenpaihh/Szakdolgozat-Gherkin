# Cluster: 3
# AI: DEEPSEEK
# Tesztesetek száma: 6

Feature: OOXML MS PowerPoint Emphasis Animation Effects Support

  Background:
    Given an apache.org account is available to get sample documents

  Scenario Outline: Verify OOXML emphasis animation effect support in AOO
    Given the sample document "<document>" from svn "<svn_url>" is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or by pressing F5
    And the animation effect is observed as shown in the attached "<video>"
    When the sample document "<document>" is opened in AOO
    Then it can be opened successfully
    And when played by main menu or by pressing F5 it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document                                                | svn_url                                                                                  | video                                            |
      | FFCMS2007FFCSD_Animation_Transparency0030.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Transparency0030.avi    |
      | FFCMS2007FFCSD_Animation_Transparency0040.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Transparency0040.avi    |
      | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx        | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_StyleEmphasis0010.avi   |
      | FFCMS2007FFCSD_Animation_Transparency0020.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Transparency0020.avi    |
      | FFCMS2007FFCSD_Animation_Transparency0010.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Transparency0010.avi    |
      | FFCMS2007FFCSD_Animation_Teeter0020.pptx               | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Teeter0020.avi          |