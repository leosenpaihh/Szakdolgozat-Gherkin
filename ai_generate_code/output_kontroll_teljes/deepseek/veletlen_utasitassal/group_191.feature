# Csoport: 191
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-1978_Animation-Extrance-Credits_Effect.html
# Teszt: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html

Feature: Spreadsheet and Presentation Test Cases

  Scenario: AOOTest-323 Core function filter standard filter case sensitive
    Given a spreadsheet document is created
    When the following data is input to cells A1:C24
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Feb   | 1800  |
    Then the standard filter with case sensitive option can be applied

  Scenario: AOOTest-1978 Animation entrance credits effect
    Given the sample document FFCMS2007FFCSD_Animation_Credits0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1821 Animation emphasis basic complementary color effect
    Given the sample document FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress
