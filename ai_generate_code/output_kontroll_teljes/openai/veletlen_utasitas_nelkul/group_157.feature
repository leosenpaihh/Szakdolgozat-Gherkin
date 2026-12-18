# Csoport: 157
# Feltetel: veletlen_utasitas_nelkul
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
  Scenario: Test context menu can work well when select chart area
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc. (All chart element should be enable)
    When Select chart area
    Then Chart area is selected correctly
    When Right click mouse
    Then Pop up context menu
    And Select Format Chart Area
    Then Chart Area dialog is pop up
    When Make some settings on Chart Area dialog and click OK
    Then Settings applied to chart area correctly
    When Repeat step 3 and step 4
    And Select Insert Titles
    Then Pop up insert title dialog
    When Input title and click OK
    Then Title is created successfully
    When Repeat step 3 and step 4
    And Select Chart Type
    Then Chart Type dialog pop up correctly
    When Change type and click OK
    Then Change applied correctly

  Scenario: Test context menu can work well when select chart Floor
    Given New a sc document, input some data and create a 3D chart
    And Add chart title, grid, data series etc. (All chart element should be enable)
    When Select chart floor
    Then Chart area is selected correctly
    When Right click mouse
    Then Pop up context menu
    And Select 3D View
    Then 3D View dialog is pop up
    When Make some settings on 3D View dialog and click OK
    Then Setting applied correctly

Feature: OOXML Support Testing
  Scenario: Check OOXML (MS Word) support with feature Footnotes & Endnotes (FootnotesPosition), in AOO
    Given Open the sample document in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the bookmark as cross reference in step 1 and step 2
    Then It displays same between MS Word and AOO Writer

  Scenario: Check OOXML (MS PowerPoint) support with feature Grow/Shrink Vertical Direction Larger Amount Basic Emphasis Animation Effect in AOO
    Given Open the sample document in MS PowerPoint 2007 and play it
    When Open it in AOO
    Then It can be opened successfully
    When Play it in AOO
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Table Cell Protection
  Scenario: Test set table cell protect
    Given Open AOO
    When New a writer document
    Then New successfully
    When Insert a table, and set all table cell protect
    Then Setting successfully
    When Save to odt, close and reopen to check the table cell protect setting
    Then Setting verified
    When Save to doc, close and reopen to check the table cell protect setting
    Then Setting verified
    When Close AOO
    Then Closed successfully

Feature: Writer 2D Chart Adjustments
  Scenario: Adjust chart type to 3D column
    Given Launch Applications and create a sc document and input data
    When Select a range from the data then click Insert -> Chart
    And Click Finish button and a chart is created
    When Double-click the chart to enter chart edit mode
    Then Expected result is displayed
    When Click Layout -> Chart Type
    Then Chart Type dialog pops up
    When Check Column in left panel
    Then Column type is displayed in right panel
    When Select one type in the type list
    Then The chart changes to the selected 3D type
    When Change the 3D Look to Simple or Realistic
    Then The chart changes to the setting
    When Click OK
    Then Save and close document then re-open
    Then The chart setting is not lost

  Scenario: Adjust chart type to pie
    Given Launch Applications and create a sc document and input data
    When Select a range from the data then click Insert -> Chart
    And Click Finish button and a chart is created
    When Double-click the chart to enter chart edit mode
    Then Expected result is displayed
    When Click Layout -> Chart Type
    Then Chart Type dialog pops up
    When Check 'Pie' in left panel
    Then Pie type is displayed in right panel
    When Select one type in the type list
    Then The chart changes to the selected Pie type
    When Check the option '3D Look'
    Then The chart changes to the setting
    When Click OK
    Then Save and close document then re-open
    Then The chart setting is not lost

Feature: Auto Filter Functionality
  Scenario: Verify Auto Filter top 10 functionality
    Given Create a spreadsheet document
    When Input a list of numbers in a column and a label in the first cell of the data range
    Then Expected Results are displayed
    When Click the menu 'Data -> Filter -> Auto Filter'
    Then A small icon button is added at the top right corner of the first cell of the list
    When Click the icon button and select 'Top 10' in the popped list box
    Then Only the numbers in top 10 are displayed
