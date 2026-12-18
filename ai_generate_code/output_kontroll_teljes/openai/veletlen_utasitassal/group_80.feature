# Csoport: 80
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1952_Animation-Extrance-Center_Revolve_Effect.html
# Teszt: AOOTest-1810_Font_size.html

Feature: OOXML Support in AOO

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Verify animation effect in AOO for MS PowerPoint documents
    Given the user opens the sample document "<sample_document>" in MS PowerPoint 2007
    When the user plays the document via main menu
    Then the user should see the animation effect
    When the user opens the same document in AOO
    Then the document can be opened successfully
    When the user plays it in AOO
    Then the animation effect should display the same as in MS PowerPoint

    Examples:
      | sample_document                                    |
      | FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx |

  Scenario Outline: Verify font size support in AOO for MS Word documents
    Given the user opens the sample document "<sample_document>" in MS Word 2007
    When the user checks the character styles
    Then the user should see the display in AOO is the same as in MS Word

    Examples:
      | sample_document                                      |
      | FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx |
