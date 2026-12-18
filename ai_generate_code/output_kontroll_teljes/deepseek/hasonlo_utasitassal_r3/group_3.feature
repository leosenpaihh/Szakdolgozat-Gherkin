# Csoport: 3
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html

Feature: OOXML MS PowerPoint emphasis animation effect support in AOO

  Background:
    Given an apache.org account is available to get the sample document

  Scenario Outline: Check OOXML MS PowerPoint support for basic emphasis animation effects in AOO
    Given the sample document "<document>" from svn "<svnPath>" is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in the attached "<aviFile>"
    When the sample document "<document>" is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document                                          | svnPath                                                                                    | aviFile                                          |
      | FFCMS2007FFCSD_Animation_Transparency0030.pptx    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Transparency0030.avi    |
      | FFCMS2007FFCSD_Animation_Transparency0040.pptx    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Transparency0040.avi    |
      | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx   | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_StyleEmphasis0010.avi   |
      | FFCMS2007FFCSD_Animation_Transparency0020.pptx    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Transparency0020.avi    |
      | FFCMS2007FFCSD_Animation_Transparency0010.pptx    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Transparency0010.avi    |
      | FFCMS2007FFCSD_Animation_Teeter0020.pptx          | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Teeter0020.avi          |
