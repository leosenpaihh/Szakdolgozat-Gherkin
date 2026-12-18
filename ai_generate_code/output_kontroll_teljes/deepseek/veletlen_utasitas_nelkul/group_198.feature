# Csoport: 198
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
# Teszt: AOOTest-1958_Animation-Extrance-Shape_In_Direction_Circle_Shape_Effect.html

Feature: OOXML Animation Effects Support in AOO

Scenario: AOOTest-1817 Animation Emphasis Basic Style Emphasis Effect
Given the sample document FFCMS2007FFCSD_Animation_70.pptx is available from svn
When the sample document is opened in MS PowerPoint 2007 and played by main menu or F5
Then the animation effect is observed
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or F5
Then it displays the same between MS PowerPoint and AOO Impress

Scenario: AOOTest-1958 Animation Entrance Shape In Direction Circle Shape Effect
Given the sample document FFCMS2007FFCSD_Animation_Circle0010.pptx is available from svn
When the sample document is opened in MS PowerPoint 2007 and played by main menu or F5
Then the animation effect is observed
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or F5
Then it displays the same between MS PowerPoint and AOO Impress
