# Csoport: 129
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-102_Table-TableName.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html
# Teszt: AOOTest-1945_Cross_reference_equation.html
# Teszt: AOOTest-1994_Animation-Extrance-Swivel_Effect.html
# Teszt: AOOTest-1833_Column_with_picture.html

Feature: Table name and OOXML feature compatibility tests

  Scenario: Set table name and verify after saving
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

  Scenario: Keyboard navigation for chart include hidden values option
    Given New a sc document and create some data
    When Using the data create a chart
    And Double click the chart, enter edit mode
    And Select a data series and right click mouse, from context menu select Format data series
    And Go to Options tab, Press alt+V
    Then Check box Include values from hidden cells is select
    When Press tab
    Then Check box Include values from hidden cells could be selected
    And JAWS can announce the new UI properly

  Scenario: Cross reference equation OOXML compatibility
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the bookmark as cross reference in step 1 and step 2
    Then It displays same between MS Word and AOO Writer

  Scenario: Swivel entrance animation OOXML compatibility
    Given Open the sample document FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx from svn in MS PowerPoint 2007
    When Play it by main menu or press F5
    Then animation effect is shown
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Character border style OOXML compatibility
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the character styles in step 1 and step 2
    Then It displays same between MS Word and AOO Writer
