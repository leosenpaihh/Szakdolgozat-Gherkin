# Csoport: 96
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
# Teszt: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html

Feature: Chart Context Menu Data Point
  Scenario: Test context menu can work well when select chart data point
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Select chart data point
    Then Chart point is select correctly
    When Right click mouse
    Then Pop up context menu
    When Select Format Data Point
    Then Data Point dialog is pop up
    When Make some setting on Data Point dialog and click ok
    Then Setting applied to select column correctly
    When Repeat step 3 and step 4
    And Select Create Single Data Label
    Then Data Label is created for the select data point
    When Select the data point which select in step3 again, right click mouse
    Then Pop up context menu
    When Select Format Single Data Label
    Then Pop up dialog
    When Make some changes and click oK
    Then Setting is applied correctly
    When Repeat step 9
    And Select Delete Single Data Label
    Then Data Label deleted correctly
    When Repeat step9
    And Select Reset Data Point
    Then Data point reset correctly

Feature: Animation Emphasis Basic Amount Transparency Effect
  Scenario: Check OOXML(MS PowerPoint) support with feature 25% Amount Transparency Basic Emphasis Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_Transparency0010.pptx from svn in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Data Subtotals Function Varsample
  Scenario: Test subtotals function Var(sample)
    Given Launch application
    And Create a new spreadsheet document
    And Insert some data for Subtotals
    When Select the cell range that you want to calculate subtotals for
    And Click 'Data->Subtotals'
    Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value
    When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data
    And In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal
    And In the 'Use function' box, select the function 'Var(sample)'
    And Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Click the cell that contains the result of subtotal
    Then There is a formula =SUBTOTAL(10,...) shown in formula bar

Feature: Windows Chart Asian Typography High Contrast Schema Inherited
  Scenario: Test Asian Typography page is inherit high contrast schema
    Given Go to Control Panel -> Accessibility Options. On the Display tab, check the option 'Use High Contrast'. Click the 'Settings' button and select the high contrast scheme 'High Contrast White'. Click the OK button and then the Apply button
    When New a sc document and create some data
    And Using the data create a chart and insert a title
    Then Check Bubble chart icon inherit high contrast scheme 'High Contrast White'
    When Double click the chart, enter edit mode
    And select the title and from context menu select format title, go to Asian Typography page
    Then Check it inherit high contrast scheme 'High Contrast White'
    When Repeat step 3-4
    Then To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited

Feature: Sort Options Custom Sort Order Predefined in Preferences New List
  Scenario: Test custom sort order predefined in preferences new list
    Given Click Tools->Options->OpenOffice Calc->Sort Lists. Click New button. Input custom order in Entries field, for example, 'red yellow blue green white black', then click Add button. Click OK to close Options
    When Launch Applications then create a sc document
    And Input some data
    When Select an item in 'Sort first by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending in alphabet order
    When Undo Redo for several times
    Then Work correctly
    When Copy original data to another sheet
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending in custom order
    When Undo Redo for several times
    Then Work correctly
    When Save and close document
    And Reopen document
    Then Verify data sort is not lost
