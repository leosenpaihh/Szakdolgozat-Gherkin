# Csoport: 129
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-102_Table-TableName.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html
# Teszt: AOOTest-1945_Cross_reference_equation.html
# Teszt: AOOTest-1994_Animation-Extrance-Swivel_Effect.html
# Teszt: AOOTest-1833_Column_with_picture.html

Feature: Apache OpenOffice Functionality and Interoperability Testing

Scenario: Verify Table Name Persistence in AOO
  Given I open AOO
  And I create a new text document
  And I insert a table and set the table name
  When I save to "<format>", close and reopen the document
  Then the table name should match the setting
  And I close AOO

  Examples:
    | format |
    | odt    |
    | doc    |

Scenario: Verify JAWS accessibility for Include values from hidden cells option
  Given I create a new spreadsheet document and create some data
  And I create a chart using the data
  And I double click the chart to enter edit mode
  And I select a data series and open Format data series from context menu
  When I navigate to the Options tab and press Alt+V
  And I press Tab
  Then the Include values from hidden cells check box should be selected
  And JAWS should announce the new UI properly

Scenario Outline: Verify OOXML feature support in AOO
  Given I have access to the sample document "<document_name>" from "<url>"
  And I open the document in MS Office
  When I open the document in AOO
  Then it should open successfully
  And the display in AOO should match the display in MS Office

  Examples:
    | document_name | url |
    | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ |
    | FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/ |
