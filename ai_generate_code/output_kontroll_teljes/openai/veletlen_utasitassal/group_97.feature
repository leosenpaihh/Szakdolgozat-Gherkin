# Csoport: 97
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1972_Footnotes_Endnotes_StartAt.html
# Teszt: AOOTest-1807_Font_color.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-1989_Animation-Extrance-Dissolve_in_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: OOXML Support in AOO

  Background: 
    Given Need apache.org account to get sample document

  Scenario Outline: Check OOXML support for animation and formatting features
    Given Open the sample document <document> in <application>
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    And It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Examples:
    | document                                                            | application        |
    | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx                       | MS PowerPoint 2007 |
    | FFCMS2007FFCSD_Animation_Dissolve0010.pptx                         | MS PowerPoint 2007 |
    | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx                       | MS PowerPoint 2007 |

  Scenario: Check OOXML(MS Word) support with Footnotes&Endnotes (StartAt)
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the bookmark as cross reference in step 1 and step 2
    Then It displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with Font color
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the following character styles in step 1 and step 2
    Then It displays same between MS Word and AOO Writer

  Scenario: Check chart title formatting in AOO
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
