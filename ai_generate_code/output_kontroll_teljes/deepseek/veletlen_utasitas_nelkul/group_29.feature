# Csoport: 29
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-1880_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html

Feature: Support 1024 columns data with subtotals and page break between groups
  Scenario: AOOTest-376 Support 1024ColumnsData-Subtotals Page break between groups
    Given Create a spreadsheet document
    When Input data into a range of cells between Column 1000 and Column 1024 (Column ALM and Column AMJ) with the first row as column labels
    And Select the area in the sheet that you want to calculate subtotals for
    And Click 'Data - Subtotals'
    Then The 'Subtotals' dialog appears
    When In the 'Group By' box select the column that you want to add the subtotals to
    And In the 'Calculate subtotals for' box select the check boxes for the columns containing the values that you want to subtotal
    And In the 'Use function' box select the function that you want to use to calculate the subtotals
    And Click 'Option' tab page and select 'Page break between groups' check box
    And Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data (However there is no page break between each last subtotaled data of current level and its upper level)


Feature: TOC Settings Custom TOC Style
  Scenario: AOOTest-81 TOCSettings-CustomTOCStyle
    Given It is to verify Custom TOC styles have same looking with that in MS Word 2003
    And Download sample file locally
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for all sample files
    Then ditto


Feature: TOC Compatibility with MS Word 2010
  Scenario: AOOTest-181 TOC-Compatibility-MS2010
    Given test TOC's compatibility with MS Word 2010 and generate doc file with TOC via MS Word 2010
    And Download sample file locally
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2010
    Then TOC in AOO is same as that in MS Word 2010
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2010
    Then TOC display well same as original doc file in MS Word 2010
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003


Feature: Animation Emphasis Basic Spin CounterClockwise Direction Full Spin Amount Effect
  Scenario: AOOTest-1880 Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Full_Spin_Amount_Effect
    Given Check OOXML(MS PowerPoint) support with feature Spin CounterClockwise Direction Full Spin Amount Basic Emphasis Animation Effect in AOO
    And Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Spin0080.pptx from svn in MS PowerPoint 2007 and play it by main menu or press F5 and see animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress


Feature: Core Function Filter Auto Filter with chart
  Scenario: AOOTest-312 CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart
    Given Create a spreadsheet document
    When Input a list of numbers in a column and a label in the first cell of the data range and select all of them
    And Select main menu 'Insert - Chart'
    Then Chart is Created successfully
    When Select all data range again
    And Click the menu 'Data - Filter - Auto Filter'
    Then A small icon button is added at the top right corner of the first cell of the list
    When Click the icon button and select a specifical data in the popped list box
    Then Only row that specifical data in it is shown and only specifical data object in chart is shown


Feature: Chart Context Menu Drawing Object
  Scenario: AOOTest-731 Chart_ContextMenu_Drawing_Object_2
    Given Test context menu can work well when select Drawing Object
    When New a sc document input some data and create a chart
    And Add chart title grid data series etc with all chart element enabled
    And New a SD document create a drawing object and copy this drawing obj to chart in SC in chart edit mode
    Then chart is pasted correctly
    When Select the inserted drawing object and right click Mouse
    Then Pop Up context menu as below picture
    When Select Text Object Properties
    Then Pop up text object properties
    When Make some changes and click OK
    Then Changes applied to shape correctly
    When Repeat step 4 and select Position and Size
    Then Pop position and size dialog
    When Make some changes and click OK
    Then Changes applied to shape correctly


Feature: TOC Settings One TOC Entry
  Scenario: AOOTest-75 TOCSettings-OneTOCEntry
    Given Verify TOC with only one entry can be loaded exported to DOC and exported to ODT
    And Download sample file locally
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003


Feature: Create an instant filter with VLOOK formula with sample file
  Scenario: AOOTest-325 create_an_instant_filter_with_VLOOK_formula_with_the_sample_file
    Given Create a new spreadsheet document and input below data in range A1:C24
    Then Month Sales Jan 1200 Jan 1500 Jan 1800 Jan


Feature: Animation Entrance Float in Float Up Direction Effect
  Scenario: AOOTest-1936 Animation-Extrance-Float_in_Float_Up_Direction_Effect
    Given Check OOXML(MS PowerPoint) support with feature Float in Float Up Direction Effect Entrance Animation Effect in AOO
    And Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Ascend0010.pptx from svn in MS PowerPoint 2007 and play it by main menu or press F5 and see animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress
