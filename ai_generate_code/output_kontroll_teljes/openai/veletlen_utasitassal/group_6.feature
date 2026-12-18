# Csoport: 6
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-1940_Animation-Extrance-Bounce_Effect.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-1902_Comments_macro.html
# Teszt: AOOTest-1951_Animation-Extrance-Shape_Out_Direction_Box_Shape_Effect.html
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html
# Teszt: AOOTest-1822_Animation-Emphasis-Basic-Fill_Color_Effect.html
# Teszt: AOOTest-346_Sort_Options_Language.html
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html
# Teszt: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
# Teszt: AOOTest-1944_Cross_reference_endnote.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html
# Teszt: AOOTest-92_Table-Row_Height.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html
# Teszt: AOOTest-95_Table-Border.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-246_Graphic_Bullet-indent.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-1881_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Two_Spins_Amount_Effect.html

Feature: AOO Test Cases

  Scenario Outline: Validity and Data Management
    Given <InitialSteps>
    When <ActionSteps>
    Then <ExpectedResults>
    
    Examples:
      | InitialSteps                                                                                                                      | ActionSteps                                                                                                      | ExpectedResults                                                                                                        |
      | Launch application.                                                                                                               | Select a cell range and click menu 'Data -) Validity', select Criteria tab                                        | Validity dialog is closed.                                                                                            |
      | Create a new spreadsheet document and insert data.                                                                                | Select 'Date' from 'Allow'                                                                                      | No message dialog                                                                                                     |
      | Open AOO, input some text, and set outline effect.                                                                                  | Input '02/01/08' in the range, press 'Enter'                                                                    | A stop message dialog appears                                                                                         |
      | Insert table, input data and create 2D chart.                                                                                     | Input '12/31/07' in the range, press 'Enter'                                                                    | The date you input is not accepted                                                                                   |
      | Launch application, create a new spreadsheet document, and insert data for subtotals.                                            | Uncheck the 'Pre-sort area according to groups' on 'Options' tab page and click 'OK'                             | There is no subtotal results. And the data are not sorted.                                                            |
      | Create a table, input data, and select column(s) to copy.                                                                         | Select a cell in inner table and paste                                                                           | The data is pasted from the cell, data beyond are lost.                                                                |
      | Open document in AOO and then in Excel.                                                                                          | Check actual results of formulas with wildcard                                                                     | Operation successfully.                                                                                              |
      | Launch application then create a spreadsheet document.                                                                             | Input legal character into cell to check if the Criteria works.                                                 | Validation works normally.                                                                                            |
      | New a Text Document and input text with formatting for bullets.                                                                   | Increase indent for bullets and change formats                                                                    | Bullet will be modified correctly.                                                                                    |
      | Launch AOO and create a pie chart with custom settings.                                                                            | Insert Pie chart with custom settings                                                                              | Save and reload document successfully, all settings correct                                                           |
      | Open the sample document containing graphics and check formatting.                                                                 | Modify bullet formats and check indentation of graphic bullets                                                     | Bullets displayed correctly in both ODT and DOC formats                                                                |
      | Launch AOO and input text to set blink and outline effects.                                                                        | Save to ODT and check the effects upon reopening                                                                    | The effects display correctly as per settings                                                                          |
      | Launch AOO with CTL enabled and check text properties.                                                                             | Input texts into a cell and set alignment                                                                         | Specific text direction applied correctly.                                                                             |
      | Open a sample document and check comments for macros.                                                                             | Verify the comments display matches between MS Word and AOO                                                       | Comments display the same as in MS Word.                                                                            |
      | Check the bounce effect in a sample PowerPoint document.                                                                          | Play it by main menu and observe                                                                             | It displays the same between MS PowerPoint and AOO Impress.                                                          |
      | Modify a nested table with different formats across various settings.                                                              | Check if the inner table accepts data from the outer table                                                         | Data pasted correctly according to selection                                                                          |
      | Verify that various undo and redo functionalities work consistently across document types and edits                             | Close AOO successfully                                                                                          | Document functionalities maintained correctly                                                                          |

  Scenario Outline: Animation Effects Verification
    Given <Context>
    When <ActionSteps>
    Then <ExpectedResults>
    
    Examples:
      | Context                                                                                     | ActionSteps                                                          | ExpectedResults                                                                      |
      | Check OOXML (MS PowerPoint) support with Bounce Effect Entrance Animation Effect in AOO | Open the sample document in MS PowerPoint, Play it                       | Animation displayed successfully                                                        |
      | Check OOXML (MS PowerPoint) support with Shape Out Direction Box Shape Effect              | Open the sample document in MS PowerPoint, Play it                       | Animation displayed successfully                                                        |
      | Check OOXML (MS PowerPoint) support with Fill Color Basic Emphasis Animation Effect        | Open the sample document in MS PowerPoint, Play it                       | Animation displayed successfully                                                        |
      | Check OOXML (MS PowerPoint) support with Spin CounterClockwise Direction Two Spins Amount | Open the sample document in MS PowerPoint, Play it                       | Animation displayed successfully                                                        |

  Scenario Outline: Document Functionality Tests
    Given <PrimaryActions>
    When <DocumentInteractions>
    Then <CheckResults>

    Examples:
      | PrimaryActions                                                                        | DocumentInteractions                                                                                               | CheckResults                                                                               |
      | Open AOO, create a new writer document, and input text                                   | Save to ODT and DOC, then check the formatting after reopening                                               | Formatting and text position display correctly in both formats                               |
      | Launch application and open a sample spreadsheet                                          | Calculate subtotals while ensuring no column is selected and the combined data remains                                | Subtotals should not be calculated, and data remains as entered                               |
      | Create a table, modify cell properties for alignment and text direction settings         | Save to ODT, close and reopen                                                                                                | Text direction and cell properties applied correctly                                        |
      | Check if a formula with wildcards operates as expected when opened in different formats | Edit and save the file then check formats when reopened                                                                         | File operations perform successfully without error corrections                             |
      | Modify a nested table with regards to alignment based on list styles                      | Save changes to table structure and check list styling upon reopening                                                     | Structure remains intact with the original styling correctly applied                      |

  Scenario Outline: Installation Tests
    Given <Context>
    When <InstallationSteps>
    Then <ExpectedOutcome>
    
    Examples:
      | Context                                   | InstallationSteps                                                                             | ExpectedOutcome                                     |
      | Uninstall previous versions if any       | Navigate to the Apache OpenOffice downloaded file and run the installation program             | Installation Wizard appears successfully           |
      | Install AOO on Windows                   | Follow through with the installation process until the Completion window is shown            | AOO installed on the system as expected           |
      | Install AOO on Linux                     | Similar installation sequence following through with unpacking until completion             | AOO installed on the system as per expectations   |

  Scenario Outline: Chart and Table Settings
    Given <PrimaryActions>
    When <ChartOrTableInteractions>
    Then <VerifyResults>
    
    Examples:
      | PrimaryActions                                   | ChartOrTableInteractions                                                             | VerifyResults                                                        |
      | Create new SC document and insert chart         | Set custom properties for pie chart and save/reload                                  | Chart settings remain correct after reload                         |
      | Create new writer document and table             | Set row heights and border properties                                                  | Properties display as intended when reopening                       |
      | Input data into specified cells                  | Adjust chart elements and save the document                                            | All elements remain intact after saving and reopening               |
