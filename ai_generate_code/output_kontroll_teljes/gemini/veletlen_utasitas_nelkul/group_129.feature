# Csoport: 129
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-102_Table-TableName.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html
# Teszt: AOOTest-1945_Cross_reference_equation.html
# Teszt: AOOTest-1994_Animation-Extrance-Swivel_Effect.html
# Teszt: AOOTest-1833_Column_with_picture.html

Feature: Apache OpenOffice Document and Feature Verification

Scenario: AOOTest-102 Verify Table Name persistence
  Given I open AOO
  When I create a new text document
  And I insert a table and set table name
  And I save to odt, close and reopen to check the table name
  Then the table name is same with the setting
  And I save to doc, close and reopen to check the table name
  Then the table name is same with the setting
  And I close AOO

Scenario: AOOTest-309 Verify KeyBoardChart Include value hidden accessibility
  Given I open AOO
  When I create a new sc document and create some data
  And I use the data to create a chart
  And I double click the chart to enter edit mode
  And I select a data series and right click to select Format data series
  And I go to Options tab and press alt+V
  Then the check box Include values from hidden cells is selected
  When I press tab
  Then the check box Include values from hidden cells could be selected
  And JAWS announces the new UI properly

Scenario: AOOTest-1945 Check OOXML Cross reference equation support
  Given I need an apache.org account to get sample document
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
  And I open it in AOO
  Then it is opened successfully
  And the bookmark as cross reference displays the same between MS Word and AOO Writer

Scenario: AOOTest-1994 Check OOXML Swivel Effect Animation support
  Given I need an apache.org account to get sample document
  When I open the sample document FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx in MS PowerPoint 2007
  And I play it by main menu or press F5 to see animation effect
  And I open it in AOO
  Then it is opened successfully
  When I play it by main menu or press F5 in AOO
  Then it displays the same between MS PowerPoint and AOO Impress

Scenario: AOOTest-1833 Check OOXML Column with picture support
  Given I need an apache.org account to get sample document
  When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
  And I open it in AOO
  Then it is opened successfully
  And the character styles display the same between MS Word and AOO Writer
