# Csoport: 182
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1949_Cross_reference_NumberedItem.html
# Teszt: AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html

Feature: Cross reference NumberedItem support in OOXML MS Word documents

Scenario: Check OOXML MS Word support with feature Cross reference NumberedItem in AOO
Given an apache.org account is available to get the sample document
When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
And the same document is opened in AOO
Then it can be opened successfully
And the bookmark as cross reference in step 1 and step 2 displays the same between MS Word and AOO Writer

Feature: Core Function Data Filter Advance Filter

Scenario: Core Function Data Filter Advance Filter
Given the test case metadata is recorded
When the manual test is executed
Then the test result is verified
