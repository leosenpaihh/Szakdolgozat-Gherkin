# Csoport: 77
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1943_Cross_referencebookmark.html

Feature: OOXML Compatibility Testing

Scenario: Check OOXML support with 75% Amount Transparency Basic Emphasis Animation Effect
Given I have an Apache account to access the sample document FFCMS2007FFCSD_Animation_Transparency0030.pptx
When I open the document in MS PowerPoint 2007 and play the animation
And I open the document in AOO Impress
And I play the animation in AOO Impress
Then the animation effect displays the same between MS PowerPoint and AOO Impress

Scenario: Check OOXML support with Cross reference bookmark
Given I have an Apache account to access the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx
When I open the document in MS Word 2007
And I open the document in AOO Writer
Then the bookmark as cross reference displays the same between MS Word and AOO Writer
