# Csoport: 182
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1949_Cross_reference_NumberedItem.html
# Teszt: AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html

Feature: Cross reference NumberedItem support in AOO

  Scenario: Check OOXML(MS Word) support with feature Cross reference(NumberedItem) in AOO
    Given I have an apache.org account to access the sample document
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the SVN repository in MS Word 2007
    And I open the document in AOO
    Then the document should open successfully
    And the bookmark as cross reference should display the same in AOO Writer as it does in MS Word

Feature: Advance Filter Core Functionality

  Scenario: Validate Advance Filter functionality
    Given the test focus is set to Advance Filter
    When I perform a manual test of the Advance Filter feature
    Then the system should verify the core functionality of the filter
