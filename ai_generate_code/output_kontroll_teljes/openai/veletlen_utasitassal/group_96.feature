# Csoport: 96
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
# Teszt: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html

Feature: Chart Context Menu and Data Point Interactions
  Scenario Outline: Interacting with chart data points
    Given <step1>
    And <step2>
    And <step3>
    When <step4>
    Then <step5>
    And <step6>
    And <step7>
    When <step8>
    Then <step9>
    And <step10>
    When <step11>
    Then <step12>
    And <step13>
    When <step14>
    Then <step15>
    And <step16>
    When <step17>
    Then <step18>

  Examples:
    | step1                                                      | step2                                                           | step3                                                       | step4                                                                 | step5                                                         | step6                                                                 | step7                                                                 | step8                                                                 | step9                                          | step10                                | step11                                                              | step12                                          | step13                            | step14                       | step15                    | step16                       | step17                               | step18               |
    | New a sc document, input some data and create a chart    | Add chart title, grid, data series etc (All chart element should be enable) | Select chart data point                                     | Right click mouse                                                      | Pop up context menu                                          | Select Format Data Point                                                | Data Point dialog is pop up                                          | Make some setting on Data Point dialog and click ok | Setting applied to select column correctly. | Repeat step 3 and step 4                       | Select Create Single Data Label                                        | Data Label is created for the select data point | Select the data point which select in step 3 again, right click mouse | Pop up context menu like below: check   | Select Format Single Data Label                                 | Pop up below dialog       | Make some changes and click ok   | Setting is applied correctly | Repeat step 9         | Select Delete Single Data Label                       | Data Label deleted correctly  | Repeat step 9                         | Select Reset Data Point                            | Data point ret correctly.                                              | Manual                      | Importance:                |

Feature: OOXML Animation Effect Testing
  Scenario Outline: Checking OOXML support for animation effects
    Given <step1>
    When <step2>
    Then <step3>

  Examples:
    | step1                                                                                                  | step2                                | step3                                                     |
    | Open the sample document FFCMS2007FFCSD_Animation_Transparency0010.pptx in MS PowerPoint 2007      | Play it by main menu (or press F5) | It displays same between MS PowerPoint and AOO Impress |

Feature: Data Subtotals Functionality
  Scenario: Testing Data Subtotals functionality
    Given Launch application
    And Create a new spreadsheet document
    And Insert some data for Subtotals
    When Select the cell range that you want to calculate subtotals for
    Then Click 'Data-) Subtotals' and verify 'Subtotal' dialog appears
    When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data
    And In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal
    And In the 'Use function' box, select the function 'Var(sample)'
    When Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Click the cell that contains the result of subtotal
    Then There is a formula =SUBTOTAL(10,...) shown in formula bar

Feature: High Contrast Schema Inheritance
  Scenario Outline: Testing Asian Typography page for high contrast schema inheritance
    Given Go to Control Panel -) Accessibility Options
    And Check 'Use High Contrast' and select the scheme
    When <step1>
    Then <step2>
    And <step3>
    When <step4>
    Then <step5>
    And <step6>

  Examples:
    | step1                                         | step2                                                            | step3                                                                   | step4                                        | step5                                                            | step6                                                   |
    | New a sc document and create some data      | Using the data create a chart and insert a title               | Check Bubble chart icon inherit high contrast scheme 'High Contrast White' | Double click the chart, enter edit mode  | Check it inherit high contrast scheme 'High Contrast Black(Extra Large)' | Repeat step 3-4                                                   |

Feature: Custom Sort Order Functionality
  Scenario Outline: Custom sort order preferences and operation
    Given <step1>
    When <step2>
    And <step3>
    And <step4>
    Then <step5>
    And <step6>
    When <step7>
    And <step8>
    Then <step9>
    When <step10>
    And <step11>

  Examples:
    | step1                                                                                  | step2                                                        | step3                             | step4                                | step5                                                      | step6                                                      | step7                                                                          | step8                                        | step9                                                 | step10                     | step11                                                            |
    | Click Tools-)Options-)OpenOffice Calc-)Sort Lists                                     | Click New button                                             | Input custom order in Entries field and click Add button | Click OK to close Options | Launch Applications then create a sc document | Input some data.   | Select an item in 'Sort first by' list and choose 'Ascending'. | Verify data is sorted by the selected item ascending in alphabet order. | Undo * Redo for several times. | Copy original data to another sheet. | Select an item in 'Sort by' list and choose 'Ascending'. | Verify data is sorted by the selected item ascending in custom order. | Undo * Redo for several times. | Save and close document. | Reopen document. | Verify data sort is not lost. |
