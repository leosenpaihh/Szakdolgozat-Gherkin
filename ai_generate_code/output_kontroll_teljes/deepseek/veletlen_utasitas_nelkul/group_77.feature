# Csoport: 77
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1943_Cross_referencebookmark.html

Feature: OOXML support in AOO

Scenario: AOOTest-1916 Animation Emphasis Basic 75 Amount Transparency Effect
Given the sample document FFCMS2007FFCSD_Animation_Transparency0030.pptx from svn is opened in MS PowerPoint 2007 and played by main menu or F5 to see the animation effect
When the sample document is opened in AOO
Then it can be opened successfully
And when played by main menu or F5 it displays the same between MS PowerPoint and AOO Impress

Scenario: AOOTest-1943 Cross reference bookmark
Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn is opened in MS Word 2007
When the sample document is opened in AOO
Then it can be opened successfully
And the bookmark as cross reference in step 1 and step 2 displays the same between MS Word and AOO Writer
