# Csoport: 198
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
# Teszt: AOOTest-1958_Animation-Extrance-Shape_In_Direction_Circle_Shape_Effect.html

Feature: OOXML Animation Support in AOO Impress

  Scenario: Verify basic emphasis animation effect
    Given the sample document FFCMS2007FFCSD_Animation_70.pptx from MS PowerPoint 2007
    And the animation effect is recorded in MS PowerPoint 2007
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Verify shape in direction circle entrance animation effect
    Given the sample document FFCMS2007FFCSD_Animation_Circle0010.pptx from MS PowerPoint 2007
    And the animation effect is recorded in MS PowerPoint 2007
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
