# Csoport: 30
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-1950_Cross_reference_table.html
# Teszt: AOOTest-1829_Column_with_chart.html

Feature: Core Function Filter and OOXML Support

Scenario: AOOTest-324 Core Function Filter Standard Filter Copy result to
Given I create a spreadsheet document
And I create the following data in range A1:C24
| Column 1 | Column 2 |
| Month | Sales |
| Jan | 1200 |
| Jan | 1500 |
| Jan | 1800 |
| Jan | 1600 |
| Jan | 1200 |
| Jan | 1500 |

Scenario: AOOTest-1950 Cross reference table
Given I have an apache.org account to access sample documents
When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And the display of the bookmark cross reference in AOO is the same as in MS Word 2007

Scenario: AOOTest-1829 Column with chart
Given I have an apache.org account to access sample documents
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And the display of character styles in AOO is the same as in MS Word 2007
