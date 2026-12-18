# Csoport: 4
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-739_Adjust_chart_Chart_type_Bar_Normal.html
# Teszt: AOOTest-741_Adjust_chart_Chart_type_Column_3D.html
# Teszt: AOOTest-1813_Text_background_color.html
# Teszt: AOOTest-1967_Footnotes_Endnotes_NumberFormat.html
# Teszt: AOOTest-737_Adjust_chart_Chart_type_Area.html

Feature: Apache OpenOffice Document Features

  Background:
    Given the user has launched Apache OpenOffice

  Scenario Outline: Exporting and importing styles in a writer document
    Given a new writer document is opened
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    When <action5>
    Then <result5>
    When <action6>
    Then <result6>
    
    Examples:
      | action1                                                                                      | result1                     |
      | new successfully                                                                          |                            |
      | input some text, enable "style list" by "F11", switch to "Numbering styles" type, and select one style list as "Numbering list 4" | can select it             |
      | click "Modify..." button in the style list box, and the "Numbering styles" dialog pop up, switch to "options" tab, click "level 8" | the "paragraph style" enabled |
      | select one paragraph style as "heading2" or other, click "ok" button to close dialog          | the paragraph style is applied |
      | switch to "paragraph styles" in style type box, and applied the paragraph style selected in previous step to apply on the text | apply successfully         |
      | save to odt file and reopen it with AOO, and check the paragraph style                         | same with setting in previous step |

  Scenario Outline: Adjusting chart to Bar type
    Given a new sc document is created and data is input
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    When <action5>
    Then <result5>
    When <action6>
    Then <result6>
    
    Examples:
      | action1                                             | result1                             |
      | select a range from the data then click Insert->Chart | Chart is created on the selected range |
      | Click Layout->Chart Type.                          | Chart Type dialog pops up.         |
      | Check 'Bar' in left panel.                        | Bar type is displayed in right panel. |
      | Select one type in type list:                     | The chart changes to the selected normal type. |
      | Click OK.                                         |                                   |
      | Save and close document then re-open.             | The chart setting is not lost.     |

  Scenario Outline: Adjusting chart to Column 3D type
    Given a new sc document is created and data is input
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    When <action5>
    Then <result5>
    
    Examples:
      | action1                                             | result1                             |
      | select a range from the data then click Insert->Chart | Chart is created on the selected range |
      | Click Layout->Chart Type.                          | Chart Type dialog pops up.         |
      | Check Column in left panel.                        | Column type is displayed in right panel. |
      | Select one type in type list:                     | The chart changes to the selected 3D type. |
      | Change the 3D Look to Simple or Realistic.       | The chart changes to the setting.  |
    
  Scenario Outline: Adjusting chart to Area type
    Given a new sc document is created and data is input
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    When <action5>
    Then <result5>
    
    Examples:
      | action1                                             | result1                             |
      | select a range from the data then click Insert->Chart | Chart is created on the selected range |
      | Click Layout->Chart Type.                          | Chart Type dialog pops up.         |
      | Check 'Area' in left panel.                       | Area type is displayed in right panel. |
      | Select one type in type list in right panel:      | The chart changes to the selected Area type. |
      | Check the option '3D Look'.                       | The chart changes to the setting.  |

  Scenario Outline: Checking OOXML support for background color in text
    Given the sample document is opened in MS Word
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    
    Examples:
      | action1                                                                                      | result1                     |
      | Open the sample document FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx in MS Word 2007 | It can be opened successfully |
      | Check the character styles in step 1 and step 2                                           | It displays same between MS Word and AOO Writer |

  Scenario Outline: Checking OOXML support for footnotes and endnotes
    Given the sample document is opened in MS Word
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    
    Examples:
      | action1                                                                                      | result1                     |
      | Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007 | It can be opened successfully |
      | Check the bookmark as cross reference in step 1 and step 2                                 | It displays same between MS Word and AOO Writer |
