# Csoport: 196
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1947_Cross_reference_footnote.html
# Teszt: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html

Feature: Cross reference and endnotes position support in OOXML documents

Scenario: Check OOXML MS Word support with feature Cross reference footnote in AOO
Given need apache.org account to get sample document
When open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
And open it in AOO
Then it can be opened successfully
When check the bookmark as cross reference in step 1 and step 2
Then it displays same between MS Word and AOO Writer

Scenario: Check OOXML MS Word support with feature Footnotes and Endnotes EndnotesPosition in AOO
Given need apache.org account to get sample document
When open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
And open it in AOO
Then it can be opened successfully
When check the bookmark as cross reference in step 1 and step 2
Then it displays same between MS Word and AOO Writer
