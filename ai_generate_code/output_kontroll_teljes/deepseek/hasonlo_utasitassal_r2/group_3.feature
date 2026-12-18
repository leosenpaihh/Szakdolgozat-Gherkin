# Csoport: 3
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html

Feature: OOXML Emphasis Animation Effects Support in AOO

  Scenario Outline: Check OOXML support for basic emphasis animation effects
    Given an apache.org account is available to get the sample document
    And the sample document "<document>" from "<svnPath>" is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5 and observed in MS PowerPoint
    When the sample document "<document>" is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document                                                    | svnPath                                                                                          |
      | FFCMS2007FFCSD_Animation_Transparency0030.pptx              | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Transparency0040.pptx              | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx             | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Transparency0020.pptx              | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Transparency0010.pptx              | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Teeter0020.pptx                    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
