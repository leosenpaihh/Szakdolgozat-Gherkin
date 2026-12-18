# Csoport: 182
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1949_Cross_reference_NumberedItem.html
# Teszt: AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html

Feature: Cross reference and Filter functionality in AOO

  Scenario: Verify Cross reference NumberedItem in OOXML documents
    Given I have access to the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the Apache SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should be opened successfully in AOO Writer
    And the cross reference display in AOO Writer should match the display in MS Word 2007

  Scenario: Verify Advance Filter core functionality
    Given the feature is available in the current release
    When I perform an advance filter operation
    Then the filter should function as expected
