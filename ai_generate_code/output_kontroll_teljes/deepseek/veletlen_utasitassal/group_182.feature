# Csoport: 182
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1949_Cross_reference_NumberedItem.html
# Teszt: AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html

Feature: Cross-reference NumberedItem OOXML support

Scenario: Verify cross reference bookmark displays consistently between MS Word and AOO Writer
  Given a sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the OOXML MS Word 2007 cross_reference test data
  When the document is opened in MS Word 2007
  And the bookmark as cross reference in step 1 and step 2 is checked
  And the document is opened in AOO Writer
  Then the document opens successfully in AOO Writer
  And the cross reference display in step 2 is the same as the display in step 1 between MS Word and AOO Writer

Feature: Core function data filter advanced filter

Scenario: Filter advanced filter core function data
  Given the filter advanced filter test data is available
  When the filter advanced filter core function is executed
  Then the filter advanced filter result is verified
