# Csoport: 68
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-737_Adjust_chart_Chart_type_Area.html
# Teszt: AOOTest-176_PureText-Spacing.html

Feature: Document Formatting and Chart Management

  Background:
    Given the user has launched Apache OpenOffice

  Scenario Outline: List style of added paragraph style can be exported and imported
    When <step>
    Then <result>

    Examples:
      | step                                                                                                 | result                                                             |
      | new a writer document                                                                                | new successfully                                                   |
      | input some text, and enable "Styles and Formatting" dialog by "F11", select the "List style" from the toolbar at the top of the dialog | many styles will be shown in the style list box                   |
      | Select 'List 5' style                                                                                |                                                                 |
      | click "modify..." from context menu, and the "Numbering style" dialog pop up                        |                                                                 |
      | Select a different numbering style from default one from 'Numbering' list box, and click "OK" button to close the dialog |                                                                 |
      | Select some paragraphs and from 'Styles and Formatting' dialog, double click style 'List 5' to apply the style | The selected paragraphs are set default numbering                  |
      | Promote paragraphs selected in step 6 to level 9 by clicking promote button from toolbar 8 times      | The modified numbering in step 5 is applied to the text successfully |
      | Save to odt file and reopen it with AOO, and check the numbering                                     | the text in the document shown same effect with previous step      |

  Scenario Outline: Adjust chart type to Area and retain settings
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                             | expected_result                                              |
      | create a sc document and input data, such as this Item  Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00 |                                                        |
      | Select a range from the data then click Insert-)Chart                                              |                                                        |
      | Click Finish button and a chart is created on the selected range                                     |                                                        |
      | Double-click the chart to enter chart edit mode                                                    |                                                        |
      | Click Layout-)Chart Type.                                                                            | Chart Type dialog pops up.                              |
      | Check 'Area' in left panel.                                                                          | Area type is displayed in right panel.                  |
      | Select one type in type list in right panel:                                                        | The chart changes to the selected Area type.            |
      | Check the option '3D Look'.                                                                          | The chart changes to the setting.                        |
      | Click OK.                                                                                           |                                                        |
      | Save and close document then re-open.                                                                | The chart setting is not lost.                           |

  Scenario Outline: Test text spacing and verify settings
    When <step>
    Then <result>

    Examples:
      | step                                                             | result                                                   |
      | new a writer document                                             | new successfully                                         |
      | input some text, and set spacing as condensed between text      | setting successfully                                     |
      | repeat step 2 for 2 times, and set spacing with expanded, normal | setting successfully                                     |
      | save to odt, close and reopen to check the spacing setting      | same with setting in step 2 & 3                        |
      | save to doc, close and reopen to check the spacing setting      | same with setting in step 2 & 3                        |
      | close AOO                                                        | close successfully                                       |
