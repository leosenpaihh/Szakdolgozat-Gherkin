# Csoport: 191
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-1978_Animation-Extrance-Credits_Effect.html
# Teszt: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html

Feature: AOOTest-323 Core Function Filter Standard Filter Case Sensitive

  Scenario: Case sensitive standard filter
    Given I create a spreadsheet document
    And I input the following data to A1:C24:
      | Month | Sales | Jan |
      | Jan   | 1200  | Jan |
      | Jan   | 1500  | Jan |
      | Jan   | 1800  | Jan |
      | Jan   | 1600  | Jan |
      | Jan   | 1200  | Jan |
      | Jan   | 1500  | Jan |
      | Feb   | 1800  | Feb |
    When I apply a standard filter
    Then the filter results should be case sensitive

Feature: AOOTest-1978 Animation Entrance Credits Effect

  Scenario: Check OOXML support for Credits Effect Entrance Animation
    Given the sample document FFCMS2007FFCSD_Animation_Credits0010.pptx from svn is opened in MS PowerPoint 2007
    And I play it by main menu or press F5 and see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    And I play it by main menu or press F5
    And it displays the same between MS PowerPoint and AOO Impress

Feature: AOOTest-1821 Animation Emphasis Basic Complementary Color Effect

  Scenario: Check OOXML support for Complementary Color Basic Emphasis Animation
    Given the sample document FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx from svn is opened in MS PowerPoint 2007
    And I play it by main menu or press F5 and see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    And I play it by main menu or press F5
    And it displays the same between MS PowerPoint and AOO Impress
