# Csoport: 157
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-723_Chart_ContextMenu_ChartArea.html
# Teszt: AOOTest-1965_Footnotes_Endnotes_FootnotesPosition.html
# Teszt: AOOTest-741_Adjust_chart_Chart_type_Column_3D.html
# Teszt: AOOTest-100_Table-Cell_Protect.html
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
# Teszt: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html
# Teszt: AOOTest-746_Adjust_chart_Chart_type_Pie.html
# Teszt: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html
# Teszt: AOOTest-724_Chart_ContextMenu_ChartFloor.html

Feature: Chart Context Menu Functionality

  Scenario Outline: Test context menu can work correctly for chart
    Given <step1>
    And <step2>
    When <step3>
    Then <step4>
    And <step5>
    And <step6>
    And <step7>
    
  Examples:
    | step1                                                        | step2                                               | step3                                     | step4                                     | step5                                         | step6                                   |
    | Create a new document, input some data and create a chart  | Add chart title, grid, data series etc            | Select chart area                         | Right click mouse                           | Select Format Chart Area                      | Chart Area dialog is pop up          |
    | Create a new document, input some data and create a 3D chart| Add chart title, grid, data series etc            | Select chart floor                        | Right click mouse                           | Select 3D View                               | 3D View dialog is pop up             |

Feature: OOXML Support for Footnotes and Endnotes

  Scenario: Check OOXML (MS Word) support with feature Footnotes & Endnotes
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    When Open it in AOO
    Then Check the bookmark as cross reference to see display is the same between MS Word and AOO Writer

Feature: Chart Type Adjustment

  Scenario Outline: Adjust chart type to 3D or Pie
    Given Launch Applications and create a sc document with data
    When Select a range from the data then click Insert->Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to enter chart edit mode
    Then Click Layout->Chart Type
    And Check <chartType> in left panel
    And Select one <typeList> in type list
    And Click OK
    And Save and close document then re-open
    
  Examples:
    | chartType | typeList         |
    | Column    | 3D type (3D Look)|
    | Pie       | Pie type         |

Feature: Table Cell Protection

  Scenario: Test table cell protection functionality
    Given Open AOO and create a new writer document
    When Insert a table and set all table cells to protect
    Then Save to odt and close, then reopen to check table cell protect
    And Save to doc and close, then reopen to check table cell protect

Feature: 2D Chart Transparency Tab via Context Menu

  Scenario: Check 2D chart transparency settings
    Given New a Text Document
    When Insert->Object->Chart and create 2D chart
    And Double click on the chart to trigger the Chart Wall dialogue
    And Go to Area tab and select color then go to Transparency tab
    Then Check settings of transparency and verify effects of changes

Feature: Animation Emphasis

  Scenario: Check OOXML (MS PowerPoint) support with Grow/Shrink animation effect
    Given Open sample document in MS PowerPoint
    When Play animation in MS PowerPoint
    Then Open it in AOO and verify same animation effect by playing it

Feature: Defined List with Added Paragraph Style 

  Scenario: Import and export defined list with added paragraph style
    Given Launch Apache OpenOffice and create a new writer document
    When Enable "Styles and Formatting" dialog
    And Create a new paragraph style "NEW_Paragraph"
    And Apply "NEW_Paragraph" style to selected paragraphs
    Then Save to odt and reopen to check the numbering

Feature: Auto Filter for Top 10

  Scenario: Verify Auto Filter functionality for top 10 numbers
    Given Create a spreadsheet document
    When Input a list of numbers and label in the first cell
    And Click the menu 'Data->Filter->Auto Filter'
    Then Select 'Top 10' in the popped list box and verify results
