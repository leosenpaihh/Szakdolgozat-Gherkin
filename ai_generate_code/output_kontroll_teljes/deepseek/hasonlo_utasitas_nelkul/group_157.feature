# Csoport: 157
# Feltetel: hasonlo_utasitas_nelkul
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
    Given an apache.org account is available to get the sample document

  Scenario: AOOTest-1878 Animation Emphasis Basic Spin CounterClockwise Direction Quarter Spin Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0060.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in FFCMS2007FFCSD_Animation_Spin0060.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1882 Animation Emphasis Basic Spin CounterClockwise Direction Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0100.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in FFCMS2007FFCSD_Animation_Spin0100.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1877 Animation Emphasis Basic Spin Clockwise Direction Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0050.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in FFCMS2007FFCSD_Animation_Spin0050.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1876 Animation Emphasis Basic Spin Clockwise Direction Two Spins Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0040.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in FFCMS2007FFCSD_Animation_Spin0040.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1852 Animation Emphasis Basic Spin Clockwise Direction Quarter Spin Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0010.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in FFCMS2007FFCSD_Animation_Spin0010.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1875 Animation Emphasis Basic Spin Clockwise Direction Full Spin Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0030.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in FFCMS2007FFCSD_Animation_Spin0030.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1853 Animation Emphasis Basic Spin Clockwise Direction Half Spin Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0020.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in FFCMS2007FFCSD_Animation_Spin0020.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1879 Animation Emphasis Basic Spin CounterClockwise Direction Half Spin Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0070.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in FFCMS2007FFCSD_Animation_Spin0070.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1880 Animation Emphasis Basic Spin CounterClockwise Direction Full Spin Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0080.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in FFCMS2007FFCSD_Animation_Spin0080.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1881 Animation Emphasis Basic Spin CounterClockwise Direction Two Spins Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0090.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as in FFCMS2007FFCSD_Animation_Spin0090.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress
