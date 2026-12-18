# Csoport: 129
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-102_Table-TableName.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html
# Teszt: AOOTest-1945_Cross_reference_equation.html
# Teszt: AOOTest-1994_Animation-Extrance-Swivel_Effect.html
# Teszt: AOOTest-1833_Column_with_picture.html

Feature: AOO Test Cases

  Background:
    Given Need apache.org account to get sample document

  Scenario Outline: Testing features in AOO
    Given Open the sample document <sample_document> in <application>
    When <operation_1>
    Then <expected_result_1>
    When <operation_2>
    Then <expected_result_2>
    When <operation_3>
    Then <expected_result_3>
    
  Examples:
    | sample_document                                                | application   | operation_1                                                                                                 | expected_result_1                            | operation_2                                                                 | expected_result_2                                          | operation_3                                                                        | expected_result_3                                   |
    | MS2007FFCSW_CrossReference_Bookmark0000.docx                | MS Word 2007  | Open the sample document from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) | It can be opened successfully              | Check the bookmark as cross reference in step 1 and step 2                     | It displays same between MS Word and AOO Writer  |                                                                                      |                                                     |
    | FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx               | MS PowerPoint 2007 | Open the sample document from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis)| It can be opened successfully              | Play it by main menu(or press F5)                                             | It displays same between MS PowerPoint and AOO Impress |                                                                                      |                                                     |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx      | MS Word 2007  | Open the sample document from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) | It can be opened successfully              | Check the following character styles in step 1 and step 2                     | It displays same between MS Word and AOO Writer  |                                                                                      |                                                     | 

  Scenario: AOO Test 1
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

  Scenario: AOO Test 2
    Given 1
    When New a sc document and create some data
    Then 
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
