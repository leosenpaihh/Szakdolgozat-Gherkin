# Csoport: 191
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-1978_Animation-Extrance-Credits_Effect.html
# Teszt: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html

Feature: Spreadsheet Filtering and Presentation Animation Support

Scenario: AOOTest-323 Core Function Filter Standard Filter Case sensitive
  Given I create a spreadsheet document
  When I input the following data into cells A1:C24
    | Column1 | Column2 |
    | Month   | Sales   |
    | Jan     | 1200    |
    | Jan     | 1500    |
    | Jan     | 1800    |
    | Jan     | 1600    |
    | Jan     | 1200    |
    | Jan     | 1500    |
    | Feb     | 1800    |
  Then the data should be processed according to standard case-sensitive filter rules

Scenario: AOOTest-1978 Animation Entrance Credits Effect
  Given I have access to the sample document FFCMS2007FFCSD_Animation_Credits0010.pptx from svn
  When I open the document in MS PowerPoint 2007 and play the animation
  And I open the document in AOO Impress
  And I play the animation in AOO Impress
  Then the animation effect should be displayed consistently between MS PowerPoint and AOO Impress

Scenario: AOOTest-1821 Animation Emphasis Basic Complementary Color Effect
  Given I have access to the sample document FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx from svn
  When I open the document in MS PowerPoint 2007 and play the animation
  And I open the document in AOO Impress
  And I play the animation in AOO Impress
  Then the animation effect should be displayed consistently between MS PowerPoint and AOO Impress
