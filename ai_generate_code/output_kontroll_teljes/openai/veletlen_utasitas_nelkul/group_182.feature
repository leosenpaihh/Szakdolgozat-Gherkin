# Csoport: 182
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1949_Cross_reference_NumberedItem.html
# Teszt: AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html

Feature: Check OOXML support with Cross reference in AOO

  Background:
    Given the user has an apache.org account
    And the sample document is available at "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/MS2007FFCSW_CrossReference_Bookmark0000.docx"

  Scenario: Open and verify cross reference in AOO
    When the user opens the sample document in MS Word 2007
    Then the document should open successfully
    When the user opens the same document in AOO
    Then it should open successfully
    When the user checks the bookmark as cross reference
    Then the display in AOO should be the same as in MS Word

Feature: Core Function Data - Advanced Filter

  Scenario: Verify advanced filter functionality
    Given the user is focusing on "Manual" importance
    When the user checks the test focus
    Then the feature should first be available at the specified release
    And the requirements should be "None"
