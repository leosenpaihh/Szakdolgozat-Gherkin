# Csoport: 198
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
# Teszt: AOOTest-1958_Animation-Extrance-Shape_In_Direction_Circle_Shape_Effect.html

Feature: OOXML PowerPoint Animation Support

Scenario: Check OOXML support with Style Emphasis Basic Emphasis Animation Effect
Given I have access to the sample document FFCMS2007FFCSD_Animation_70.pptx from the SVN repository
When I open the document in MS PowerPoint 2007 and play the animation
And I open the document in AOO
Then it opens successfully
And the animation effect displayed in AOO Impress matches MS PowerPoint

Scenario: Check OOXML support with Shape In Direction Circle Shape Entrance Animation Effect
Given I have access to the sample document FFCMS2007FFCSD_Animation_Circle0010.pptx from the SVN repository
When I open the document in MS PowerPoint 2007 and play the animation
And I open the document in AOO
Then it opens successfully
And the animation effect displayed in AOO Impress matches MS PowerPoint
