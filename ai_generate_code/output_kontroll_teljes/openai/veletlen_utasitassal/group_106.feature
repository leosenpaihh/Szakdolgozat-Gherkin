# Csoport: 106
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html

Feature: Chart and Document Manipulation Testing

  Scenario Outline: Context menu operations for Y Error Bar
    Given <step1>
    And <step2>
    When <step3>
    Then <step4>
    When <step5>
    Then <step6>
    When <step7>
    Then <step8>
    When <step9>
    Then <step10>
    Examples:
      | step1                                             | step2                                       | step3                                                              | step4                                | step5                                               | step6                             | step7                                         | step8                                  | step9                                  | step10                             |
      | New a sc document, input some data and create a chart | Add chart title, grid, data series etc (All chart element should be enable) | Select one data series and click Right mouse                          | Pop up context menu                       | Select Create Y Error Bars                           | Y Error Bars created successfully | Select the Y Error Bars and right click mouse | Pop up context menu                    | Select Format Y Error Bars                | Pop up Error Bars dialog            |
      | Make some changes and click ok                      | Changes applied to mean value line successfully | Repeat step 4 and 5                                               |                                    | Select Data Range                                  | Pop up data range dialog          | Make some changes                            | Changes applied to chart successfully |                                       |                                      |      

  Scenario Outline: Verify Auto Text functionality
    Given <step1>
    When <step2>
    Then <step3>
    When <step4>
    Then <step5>
    When <step6>
    Then <step7>
    When <step8>
    Then <step9>
    And <step10>
    Examples:
      | step1                                                  | step2                                      | step3                                                      | step4                                    | step5                                                  | step6                                   | step7                                         | step8                          | step9                          | step10                            |
      | New a SW                                              | Select menu Edit-)Auto Text               | The Auto Text dialog pops up                               | Click Path button                        | The Select Paths dialog pops up                       | Click Add button, select a path, named path1, OK | The path1 is added to the list       | Do step 4 several times, select different paths to add | The pathN are added to the list | Click Cancel                        |

  Scenario Outline: Adjusting chart type to Line with Stack series
    Given <step1>
    And <step2>
    When <step3>
    Then <step4>
    When <step5>
    And <step6>
    Then <step7>
    Examples:
      | step1                                                       | step2                                         | step3                                              | step4                                            | step5                                    | step6                                                 | step7                                     |
      | Launch Application and create a sc document                 | input data and create chart                  | Double-click the chart                             | Click Layout-)Chart Type.                       | Chart Type dialog pops up               | Check 'Line' in left panel.                      | Line type is displayed in right panel.     |
      | Select one type in type list:                               | The chart changes to the selected Line type | Check the option 'Stack series' then choose 'On top' or 'Percent'. | The chart changes to the setting correctly.     | Click OK.                               | Save and close document then re-open.           | The chart setting is not lost.               |

  Scenario Outline: Input Field and Microsoft Word export functionality
    Given <step1>
    When <step2>
    Then <step3>
    And <step4>
    Examples:
      | step1                                                                                              | step2                                                                                                                                          | step3                                                            | step4                                                      |
      | Start AOO                                                                                          | Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field.Click Insert button.Click OK button. | The reference was inserted in Frame successfully                | Save as .doc file ,open and check input field in MS Office |
      | When imported Microsoft Word FILLIN fields, save as .doc file , open and check input field in MS Office | these will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled.                                                                                   |

  Scenario Outline: Dragging and moving data with hyperlinks
    Given <step1>
    When <step2>
    Then <step3>
    When <step4>
    Then <step5>
    When <step6>
    Then <step7>
    When <step8>
    Then <step9>
    Examples:
      | step1                                  | step2                                    | step3                                                       | step4                                        | step5                                     | step6                              | step7                                   | step8                              | step9                               |
      | Launch application and create a sc document | Create some hyperlinks in document: | Drag a row or column with hyperlink to other position and release mouse. | Verify the selected row/column is moved to the new position correctly. | Press Ctrl+Z or (Click 'Edit-)Undo') | Undo 'move row/column' successfully. | Press Ctrl+Y or (Click 'Edit-)Redo') | Redo 'move row/column' successfully. | Drag some rows or columns with hyperlinks to other position and release mouse. | Verify the selected rows/columns are moved to the new position correctly. |
