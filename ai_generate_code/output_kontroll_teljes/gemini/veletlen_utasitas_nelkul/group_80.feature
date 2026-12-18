# Csoport: 80
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1952_Animation-Extrance-Center_Revolve_Effect.html
# Teszt: AOOTest-1810_Font_size.html

Feature: OOXML Support in Apache OpenOffice

  Scenario: Check OOXML support for Center Revolve Effect Entrance Animation
    Given I have access to the sample document FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open the document in AOO Impress
    Then the document should open successfully
    And playing the animation in AOO Impress should display the same effect as in MS PowerPoint

  Scenario: Check OOXML support for Font size in AOO Writer
    Given I have access to the sample document FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx from the Apache SVN repository
    When I open the document in MS Word 2007
    And I open the document in AOO Writer
    Then the document should open successfully
    And the character styles and font sizes should display the same in AOO Writer as in MS Word
