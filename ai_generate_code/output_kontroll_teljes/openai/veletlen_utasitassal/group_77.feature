# Csoport: 77
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1943_Cross_referencebookmark.html

Feature: OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support for different features
    Given I open the sample document "<document>" in "<application>"
    When I play the document
    Then I see the animation effect is the same between "<application>" and AOO Impress

  Examples:
    | document                                            | application          |
    | FFCMS2007FFCSD_Animation_Transparency0030.pptx    | MS PowerPoint 2007   |
    | MS2007FFCSW_CrossReference_Bookmark0000.docx      | MS Word 2007        |

  Scenario Outline: Verify document opening in AOO
    Given I open the sample document "<document>" in AOO
    Then it can be opened successfully

  Examples:
    | document                                            |
    | FFCMS2007FFCSD_Animation_Transparency0030.pptx    |
    | MS2007FFCSW_CrossReference_Bookmark0000.docx      |

  Scenario Outline: Check cross-reference in documents
    Given I open the sample document "<document>" in AOO
    When I check the bookmark as cross reference
    Then the display in step 2 is the same with display in step 1

  Examples:
    | document                                            |
    | MS2007FFCSW_CrossReference_Bookmark0000.docx      |
