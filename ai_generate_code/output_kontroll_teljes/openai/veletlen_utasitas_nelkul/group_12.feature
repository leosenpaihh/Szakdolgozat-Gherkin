# Csoport: 12
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-1993_Animation-Extrance-Fade_Effect.html

Feature: Verify Built-in TOC styles and Fade Effect Animation

Background:
  Given the user is using Apache OpenOffice

Scenario: Verify Built-in TOC styles in Classic format
  Given the user opens a document
  When the user checks the TOC in the first page
  Then the TOC should match the styles in MS Word 2003
  And the jump function works well
  When the user updates the TOC
  Then the TOC after update should be the same as before update

Scenario: Check Fade Effect Entrance Animation in AOO
  Given the user has an apache.org account to access the sample document
  When the user opens the sample document FFCMS2007FFCSD_Animation_Fade0010.pptx in MS PowerPoint 2007
  Then the animation effect should work as expected
  When the user opens the same document in AOO
  Then it should be opened successfully
  When the user plays the presentation in AOO
  Then it should display the same animation as in MS PowerPoint
