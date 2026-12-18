# Csoport: 182
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1949_Cross_reference_NumberedItem.html
# Teszt: AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html

Feature: Cross Reference Support in AOO

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Check OOXML (MS Word) support with feature Cross reference (NumberedItem)
    When the user opens the sample document "<document>" in MS Word 2007
    Then the document is opened successfully
    When the user opens the same document in AOO
    Then it can be opened successfully
    When the user checks the bookmark as a cross reference in step 1 and step 2
    Then the display in step 2 is the same as the display in step 1

  Examples:
    | document                                            |
    | MS2007FFCSW_CrossReference_Bookmark0000.docx      |

Feature: Core Function Data - Filter - Advance Filter

  Scenario: Verify Core Function Data information
    Given no specific test cases are defined for importance
    And no specific test focus is indicated
    And no release information is mentioned for the feature first available
    And no testsuite set is defined
    And no requirements are specified
