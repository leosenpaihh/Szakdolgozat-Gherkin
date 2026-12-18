# Csoport: 54
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html

Feature: OOXML MS PowerPoint Animation Emphasis Basic Effects Support in AOO

  Scenario: AOOTest-1915 Animation Emphasis Basic 100 Percent Amount Transparency Effect
    Given need apache.org account to get sample document
    When open the sample document FFCMS2007FFCSD_Animation_Transparency0040.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And play it by main menu (or press F5) and see animation effect (see attached: FFCMS2007FFCSD_Animation_Transparency0040.avi)
    When open it in AOO
    Then it can be opened successfully
    When play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1878 Animation Emphasis Basic Spin CounterClockwise Direction Quarter Spin Amount Effect
    Given need apache.org account to get sample document
    When open the sample document FFCMS2007FFCSD_Animation_Spin0060.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And play it by main menu (or press F5) and see animation effect (see attached: FFCMS2007FFCSD_Animation_Spin0060.avi)
    When open it in AOO
    Then it can be opened successfully
    When play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress
