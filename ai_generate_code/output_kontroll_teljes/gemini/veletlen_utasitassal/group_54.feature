# Csoport: 54
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html

Feature: OOXML PowerPoint Emphasis Animation Support

Background:
Given I have an apache.org account to access the test data repository

Scenario Outline: Verify MS PowerPoint Emphasis Animation effects in AOO Impress
Given I have the sample document "<filename>" from the SVN repository
When I open the document in MS PowerPoint 2007
And I play the presentation
And I open the same document in AOO Impress
And I play the presentation in AOO Impress
Then the document should open successfully
And the animation effect should be displayed consistently between MS PowerPoint and AOO Impress

Examples:
| filename |
| FFCMS2007FFCSD_Animation_Transparency0040.pptx |
| FFCMS2007FFCSD_Animation_Spin0060.pptx |
