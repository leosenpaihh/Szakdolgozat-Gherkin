# Csoport: 30
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-1950_Cross_reference_table.html
# Teszt: AOOTest-1829_Column_with_chart.html

Feature: Apache OpenOffice document compatibility tests

  Scenario: Create spreadsheet with sales data
    Given a new spreadsheet document is created
    When the following data is entered in range A1:C24
      | A | B | C |
      | Month | Sales | Jan |
      | 1200 | Jan | |
      | 1500 | Jan | |
      | 1800 | Jan | |
      | 1600 | Jan | |
      | 1200 | Jan | |
      | 1500 | Jan | |
    Then the data is displayed correctly in the spreadsheet

  Scenario: Cross reference table support in OOXML document
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    When the same document is opened in AOO Writer
    Then it can be opened successfully
    And the bookmark cross reference display in AOO Writer is the same as in MS Word

  Scenario: Character border style support in OOXML document
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
    When the same document is opened in AOO Writer
    Then it can be opened successfully
    And the character styles display in AOO Writer is the same as in MS Word
