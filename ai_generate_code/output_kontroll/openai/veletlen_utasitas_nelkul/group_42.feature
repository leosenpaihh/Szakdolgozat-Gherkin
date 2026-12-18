# Csoport: 42
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2012_Footnotes_Endnotes_table.html
# Teszt: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html

Feature: Check OOXML Support in Apache OpenOffice

  Background: 
    Given I have an apache.org account to access sample documents

  Scenario: Validate Footnotes and Endnotes Support in AOO
    Given I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

  Scenario: Validate Bold Reveal Basic Emphasis Animation Effect Support in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_65.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    And I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress
