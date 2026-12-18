# Csoport: 157
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html
# Teszt: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
# Teszt: AOOTest-1877_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Effect.html
# Teszt: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html
# Teszt: AOOTest-1852_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Quarter_Spin_Amount_Effect.html
# Teszt: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-1879_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-1880_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-1881_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Two_Spins_Amount_Effect.html

Feature: OOXML Animation Emphasis Basic Spin Support in AOO

  Background:
    Given an apache.org account is available to obtain the sample document

  Scenario Outline: Verify Basic Spin Emphasis Animation Effect matches between MS PowerPoint and AOO Impress
    Given the sample document "<document>" from "<svn_path>" was opened in MS PowerPoint 2007
    And the animation effect was played by main menu or pressing F5 and observed as "<animation_reference>"
    When the sample document "<document>" is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5, it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document                                        | svn_path                                                                                              | animation_reference                        |
      | FFCMS2007FFCSD_Animation_Spin0010.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Spin0010.avi      |
      | FFCMS2007FFCSD_Animation_Spin0020.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Spin0020.avi      |
      | FFCMS2007FFCSD_Animation_Spin0030.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Spin0030.avi      |
      | FFCMS2007FFCSD_Animation_Spin0040.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Spin0040.avi      |
      | FFCMS2007FFCSD_Animation_Spin0050.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Spin0050.avi      |
      | FFCMS2007FFCSD_Animation_Spin0060.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Spin0060.avi      |
      | FFCMS2007FFCSD_Animation_Spin0070.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Spin0070.avi      |
      | FFCMS2007FFCSD_Animation_Spin0080.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Spin0080.avi      |
      | FFCMS2007FFCSD_Animation_Spin0090.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Spin0090.avi      |
      | FFCMS2007FFCSD_Animation_Spin0100.pptx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | FFCMS2007FFCSD_Animation_Spin0100.avi      |
