# Csoport: 191
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-1978_Animation-Extrance-Credits_Effect.html
# Teszt: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html

Feature: OOXML Support in AOO

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Verify Animation Effects in AOO
    When the user opens the sample document "<sample_document>" in MS PowerPoint 2007
    And plays it by main menu (or presses F5)
    Then the user should see the animation effect
    When the user opens it in AOO
    Then it can be opened successfully
    When the user plays it by main menu (or presses F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Examples:
    | sample_document                                         |
    | FFCMS2007FFCSD_Animation_Credits0010.pptx             |
    | FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx  |
