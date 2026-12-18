# Csoport: 3
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html
# Teszt: AOOTest-97_Table-Shadow.html
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html

Feature: AOO Test Cases

  Background:
    Given Open AOO

  Scenario Outline: Text Input Field Selection of Input Fields
    When <action>
    Then <expected_result>

    Examples:
      | action                                                       | expected_result                                                   |
      | Start AOO Writer                                            | Start Successfully.                                              |
      | Create a new field by "Create->Field->Others..."           | The reference was inserted in Frame successfully                |
      | When select the input field text selection                  | The complete Input Field can be added to the text selection.    |

  Scenario Outline: Chart Context Contrast Schema Inheritance
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                           | expected_result                                                        |
      | Go to Control Panel -) Accessibility Options.                                    |                                                                       |
      | New a sc document and create some data                                            |                                                                       |
      | Using the data create a chart                                                    | Check Bubble chart icon inherit high contrast scheme 'High Contrast White' |
      | Double click the chart, enter edit mode                                          |                                                                       |
      | Random select a chart element and right click mouse                              | Check context menu inherit high contrast scheme 'High Contrast White' |
      | Check the sensitive toolbar.                                                      | It can inherit current high contrast scheme.                          |
      | Repeat step 3-5.                                                                | To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited. |
      | Repeat step 3-5.                                                                | To check the system color scheme with Extra Large Font size can be inherited. |

  Scenario Outline: Animation Emphasis Bold Reveal Effect
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                 | expected_result                                               |
      | Open the sample document FFCMS2007FFCSD_Animation_ 65.pptx in MS PowerPoint 2007 |                                                       |
      | Open it in AOO                                                            | It can be opened successfully                                |
      | Play it by main menu(or press F5)                                        | It displays same between MS PowerPoint and AOO Impress      |

  Scenario Outline: Create a Form Letter with the Current Document
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                   | expected_result                                           |
      | New a writer, choose Tools - Mail Merge Wizard                           | You see the Mail Merge Wizard dialog.                     |
      | Select create a new document as the base for the mail merge document.   |                                                         |
      | Select Letter and click Next.                                            |                                                         |
      | On the next step of the wizard, click the Select Address List button     | You are using the correct address list.                   |
      | Next follows the Create a salutation step.                               |                                                         |
      | Click Next and finally Finish to create the mail merge                   | Create form letter successfully                           |

  Scenario Outline: Table Shadow Test
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                         | expected_result                                               |
      | New a writer document                                                          | New successfully                                             |
      | Insert a table and set table shadow                                            | Set successfully                                             |
      | Repeat step 2 for 4 times, and set shadow location as bottom left             | Set successfully                                             |
      | Save to odt, close and reopen to check the table shadow setting               | The tables setting is same with previous settings           |
      | Close AOO                                                                     | Close successfully                                          |

  Scenario Outline: Data Subtotals Function StDevPpopulation
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                   | expected_result                                              |
      | Launch Application.                                                      |                                                            |
      | Create a new spreadsheet document.                                      |                                                            |
      | Insert some data for Subtotals.                                          |                                                            |
      | Select the cell range that you want to calculate subtotals for.         |                                                            |
      | Click 'Data-) Subtotals'.                                               | The 'Subtotal' dialog appears.                              |
      | In the 'Group by' combo box select label of a column                   |                                                            |
      | In the 'Calculate subtotals for' box, select a check box              |                                                            |
      | In the 'Use function' box, select the function 'StDevP(population)'.  |                                                            |
      | Click 'OK' button.                                                      | The subtotal result is displayed in hierarchy               |
      | Click the cell that contains the result of subtotal.                    | There is a formula =SUBTOTAL(8,...) shown in formula bar.  |
