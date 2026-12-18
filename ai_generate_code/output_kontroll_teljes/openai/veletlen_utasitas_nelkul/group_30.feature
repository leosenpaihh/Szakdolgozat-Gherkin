# Csoport: 30
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-1950_Cross_reference_table.html
# Teszt: AOOTest-1829_Column_with_chart.html

Feature: Spreadsheet Document Creation and OOXML Support

  Background:
    Given I have an apache.org account to get sample documents

  Scenario: Create a spreadsheet document and input sales data
    Given I create a spreadsheet document
    When I create the following data in range A1:C24:
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Jan   | 1200  |
      | Jan   | 1500  |

  Scenario: Check OOXML support for Cross Reference feature in AOO
    Given I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn
    When I open it in AOO
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 is the same with the display in step 1

  Scenario: Check OOXML support for Underline style in AOO
    Given I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn
    When I open it in AOO
    Then it can be opened successfully
    And I check the following character styles in step 1 and step 2
    Then the display in step 2 is the same with the display in step 1
