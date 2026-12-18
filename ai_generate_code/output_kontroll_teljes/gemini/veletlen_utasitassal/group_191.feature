# Csoport: 191
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-1978_Animation-Extrance-Credits_Effect.html
# Teszt: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html

Feature: Spreadsheet Filtering and OOXML Presentation Animation Support

Scenario: Standard filter case sensitivity
  Given I create a spreadsheet document
  When I input data into A1:C24
    | Column1 | Column2 |
    | Month   | Sales   |
    | Jan     | 1200    |
    | Jan     | 1500    |
    | Jan     | 1800    |
    | Jan     | 1600    |
    | Jan     | 1200    |
    | Jan     | 1500    |
    | Feb     | 1800    |
  Then the standard filter should process the data according to case sensitivity rules

Scenario Outline: Verify OOXML animation effects in AOO Impress
  Given a sample presentation document "<document>" from the SVN repository
  When I open the document in AOO
  Then it should open successfully
  And playing the animation should display the same effect as in MS PowerPoint
  
  Examples:
    | document                                    |
    | FFCMS2007FFCSD_Animation_Credits0010.pptx   |
    | FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx |
