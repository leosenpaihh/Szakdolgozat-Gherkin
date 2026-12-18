# Csoport: 97
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1972_Footnotes_Endnotes_StartAt.html
# Teszt: AOOTest-1807_Font_color.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-1989_Animation-Extrance-Dissolve_in_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: Check OOXML support in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario: Check Grow/Shrink Vertical Direction Huge Amount Basic Emphasis Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_GrowShrink0140.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check Footnotes&Endnotes (StartAt) in AOO
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Check Font color in AOO
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_color/) in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Check Title Format Dialog Alignment in AOO
    Given New a Text Document
    When Create a chart with any type in the new created document
    And Chose item via Main Menu-)Insert-)Titles...
    Then The dialog 'Titles' show up correctly
    And Input 'This case' in the input field 'X axis' in Secondary Axes
    And Press push button 'OK'
    Then The dialog closed correctly
    And Pick up the new created title, and right click on it
    Then The context menu show up correctly
    And Chose item 'Format Title...'
    Then The dialog 'Secondary X Axis Title' show up correctly
    And switch to tab page 'Alignment'
    And Input '135' in the spin box 'Degrees'
    And Press push button 'Reset'
    Then The modification in step 9 was dropped
    And Check the check box 'Vertically stacked'
    And Press push button 'OK'
    Then The dialog 'Secondary X Axis Title' closed correctly
    And Chose item via Main Menu-)Format-)Format Selection...
    Then The Dialog 'Secondary X Axis Title' should be show up correctly
    And Press push button 'Cancel'
    Then The dialog 'Secondary X Axis Title' closed correctly

  Scenario: Check Dissolve in Effect Extrance Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_Dissolve0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check Grow/Shrink Vertical Direction Basic Emphasis Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_GrowShrink0150.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress
