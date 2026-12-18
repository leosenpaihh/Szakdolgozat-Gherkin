# Csoport: 80
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1952_Animation-Extrance-Center_Revolve_Effect.html
# Teszt: AOOTest-1810_Font_size.html

Feature: OOXML Animation and Character Style Support

  Scenario: AOOTest-1952 Animation Entrance Center Revolve Effect
    Given the sample document "FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx" is opened in MS PowerPoint 2007
    When the document is played by pressing F5 to observe the Center Revolve Effect entrance animation
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by pressing F5 in AOO Impress
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1810 Font Size Character Style
    Given the sample document "FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx" is opened in MS Word 2007
    When the character styles are checked for font size display
    And the sample document is opened in AOO
    Then it can be opened successfully
    When the character styles are checked in AOO Writer
    Then it displays the same font size between MS Word and AOO Writer
