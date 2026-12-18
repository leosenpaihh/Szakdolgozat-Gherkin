# Csoport: 129
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-102_Table-TableName.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html
# Teszt: AOOTest-1945_Cross_reference_equation.html
# Teszt: AOOTest-1994_Animation-Extrance-Swivel_Effect.html
# Teszt: AOOTest-1833_Column_with_picture.html

Feature: Table Name
  Scenario: Set table name and verify after saving and reopening
    Given Open AOO
    When New a text document
    Then new successfully
    When insert a table and set table name
    Then setting successfully
    When save to odt, close and reopen to check the table name
    Then table name is same with step 2 setting
    When save to doc, close and reopen to check the table name
    Then table name is same with step 2 setting
    When close AOO
    Then close successfully

Feature: Keyboard Chart Include Value Hidden
  Scenario: Verify Include values from hidden cells checkbox accessibility
    Given New a sc document and create some data
    When Using the data create a chart
    Then 
    When Double click the chart, enter edit mode
    Then 
    When Select a data series and right click mouse, from context menu select Format data series
    Then 
    When Go to Options tab, Press alt+V
    Then Check box Include values from hidden cells is select
    When Press tab
    Then Check box Include values from hidden cells could be selected
    When Listen to JAWS.
    Then JAWS can announce the new UI properly.
    When Manual
    Then Importance:

Feature: Cross Reference Equation OOXML Support
  Scenario: Check OOXML support for Cross reference equation
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007 (see attached screenshot: MS2007FFCSW_CrossReference_Bookmark0000.jpg)
    When Open it in AOO
    Then It can be opened successfully
    When Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: Animation Entrance Swivel Effect OOXML Support
  Scenario: Check OOXML support for Swivel Effect Entrance Animation
    Given Open the sample document FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect (see attached: FFCMS2007FFCSD_Animation_FadedSwivel0010.avi)
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Column With Picture OOXML Support
  Scenario: Check OOXML support for Underline style character border
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer
