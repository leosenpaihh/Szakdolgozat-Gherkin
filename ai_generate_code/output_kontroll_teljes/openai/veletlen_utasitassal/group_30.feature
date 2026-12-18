# Csoport: 30
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-1950_Cross_reference_table.html
# Teszt: AOOTest-1829_Column_with_chart.html

Feature: Document Functionality Tests

  Background: 
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Verify document features in AOO
    Given the user opens the sample document "<document>" in "<application>"
    When the user checks the feature "<feature>"
    Then the user verifies the display is the same between "<application>" and AOO Writer

    Examples:
      | document                                                      | application    | feature                                       |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx              | MS Word 2007   | bookmark as cross reference                   |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx     | MS Word 2007   | character styles underlined                   |

  Scenario: Create spreadsheet and input data
    Given the user creates a spreadsheet document
    And the user inputs the following data in range A1:C24
      | Month | Sales | Jan |
      | 1200  |       |     |
      | 1500  |       |     |
      | 1800  |       |     |
      | 1600  |       |     |
      | 1200  |       |     |
      | 1500  |       |     |
