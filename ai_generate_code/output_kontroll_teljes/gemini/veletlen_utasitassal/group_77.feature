# Csoport: 77
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1943_Cross_referencebookmark.html

Feature: OOXML Document Compatibility with Apache OpenOffice

  Scenario Outline: Verify support for OOXML features in AOO
    Given the sample document <document_name> is retrieved from the SVN repository
    When the document is opened in <reference_application> and the expected result is observed
    And the document is opened in AOO
    Then the document should open successfully
    And the <feature_description> should display the same result in AOO as in <reference_application>

    Examples:
      | document_name | reference_application | feature_description |
      | FFCMS2007FFCSD_Animation_Transparency0030.pptx | MS PowerPoint 2007 | 75% Amount Transparency Basic Emphasis Animation Effect |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | MS Word 2007 | Cross reference bookmark |
