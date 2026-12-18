# Csoport: 30
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-1950_Cross_reference_table.html
# Teszt: AOOTest-1829_Column_with_chart.html

Feature: Spreadsheet document creation and filtering

Scenario: Create a spreadsheet document with data in range A1:C24
  Given a new spreadsheet document is created
  When I enter the following data in range A1:C24
    | Month | Sales | Jan |
    | Jan   | 1200  | Jan |
    | Jan   | 1500  | Jan |
    | Jan   | 1800  | Jan |
    | Jan   | 1600  | Jan |
    | Jan   | 1200  | Jan |
    | Jan   | 1500  | Jan |
  Then the data is displayed correctly in the spreadsheet

Feature: OOXML Cross reference table support

Scenario: Check OOXML support with cross reference table feature in AOO
  Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
  When I open the sample document in AOO
  Then it can be opened successfully
  And I check the bookmark as cross reference in MS Word and AOO
  And the display in AOO is the same as the display in MS Word

Feature: OOXML Character border support

Scenario: Check OOXML support with character border feature in AOO
  Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
  When I open the sample document in AOO
  Then it can be opened successfully
  And I check the character styles in MS Word and AOO
  And the display in AOO is the same as the display in MS Word
