# Csoport: 77
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1943_Cross_referencebookmark.html

Feature: OOXML Support Testing

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Test 75% Amount Transparency Basic Emphasis Animation Effect in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_Transparency0030.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I should see the animation effect as in the attached video "FFCMS2007FFCSD_Animation_Transparency0030.avi"
    When I open it in AOO
    Then it should be opened successfully
    When I play it by main menu or press F5
    Then it should display the same between MS PowerPoint and AOO Impress

  Scenario: Test Cross Reference (Bookmark) feature in AOO
    Given I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
    And I check the screenshot "MS2007FFCSW_CrossReference_Bookmark0000.jpg"
    When I open it in AOO
    Then it should be opened successfully
    When I check the bookmark as cross reference in step 1 and step 2
    Then it should display the same between MS Word and AOO Writer
