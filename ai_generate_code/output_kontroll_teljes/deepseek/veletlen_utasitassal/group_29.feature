# Csoport: 29
# Feltetel: veletlen_utasitassal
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

Feature: Spreadsheet Subtotals with Page Breaks Between Groups

  Scenario: AOOTest-376 Support 1024 columns data with subtotals and page break between groups
    Given a spreadsheet document is created
    When I input data into a range of cells between Column 1000 and Column 1024 (Column ALM and Column AMJ) with the first row as column labels
    And I select the area in the sheet that I want to calculate subtotals for
    And I click Data - Subtotals
    Then the Subtotals dialog appears
    When I select the column to add subtotals to in the Group By box
    And I select the check boxes for the columns containing values to subtotal in the Calculate subtotals for box
    And I select the function to calculate subtotals in the Use function box
    And I click the Option tab page and select the Page break between groups check box
    And I click the OK button
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    And there is no page break between each last subtotaled data of current level and its upper level

Feature: Table of Contents Settings and Compatibility

  Background:
    Given a sample file is downloaded locally

  Scenario: AOOTest-81 Custom TOC style
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is same as that in MS Word 2003
    When I save it as DOC format
    Then it is saved successfully
    When I close the new saved DOC file and repeat the open and TOC check steps for the new saved DOC file in AOO
    Then the same result as corresponding steps is observed
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well and is same as the original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When I save it as ODT format, close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003
    When I repeat the above steps for all sample files
    Then the same result is observed

  Scenario: AOOTest-181 TOC compatibility with MS Word 2010
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2010
    Then the TOC in AOO is same as that in MS Word 2010
    When I save it as DOC format
    Then it is saved successfully
    When I close the new saved DOC file and repeat the open and TOC check steps for the new saved DOC file in AOO
    Then the same result as corresponding steps is observed
    When I reopen the new saved DOC file in MS Word 2010
    Then the TOC displays well and is same as the original doc file in MS Word 2010
    When I open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When I save it as ODT format, close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003

  Scenario: AOOTest-75 TOC with only one entry
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is same as that in MS Word 2003
    When I save it as DOC format
    Then it is saved successfully
    When I close the new saved DOC file and repeat the open and TOC check steps for the new saved DOC file in AOO
    Then the same result as corresponding steps is observed
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well and is same as the original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When I save it as ODT format, close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003

Feature: Animation Effects Compatibility

  Scenario: AOOTest-1880 Spin CounterClockwise Direction Full Spin Amount Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0080.pptx is opened in MS PowerPoint 2007 and the animation effect is observed
    When I open the sample document in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1936 Float in Float Up Direction Effect Entrance Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Ascend0010.pptx is opened in MS PowerPoint 2007 and the animation effect is observed
    When I open the sample document in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Auto Filter with Chart

  Scenario: AOOTest-312 Auto Filter user-defined data with chart
    Given a spreadsheet document is created
    When I input a list of numbers in a column and a label in the first cell of the data range and select all of them
    And I select main menu Insert - Chart
    Then a chart is created successfully
    When I select all data range again
    And I click the menu Data - Filter - Auto Filter
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select a specified data in the popped list box
    Then only the row that has the specified data is shown
    And only the specified data object in chart is shown

Feature: Chart Context Menu with Drawing Object

  Scenario: AOOTest-731 Context menu works when selecting Drawing Object
    Given a new sc document with some data and a chart is created
    When I add chart title, grid, data series etc with all chart elements enabled
    And I create a new SD document with a drawing object and copy it to the chart in SC in chart edit mode
    Then the chart is pasted correctly
    When I select the inserted drawing object and right click the mouse
    Then the context menu pops up
    When I select Text Object Properties
    Then the text object properties dialog pops up
    When I make some changes and click OK
    Then the changes are applied to the shape correctly
    When I repeat the previous step and select Position and Size
    Then the position and size dialog pops up
    When I make some changes and click OK
    Then the changes are applied to the shape correctly

Feature: Instant Filter with VLOOKUP Formula

  Scenario: AOOTest-325 Create an instant filter with VLOOKUP formula with the sample file
    Given a new spreadsheet document is created
    When I input the provided data in range A1:C24
    Then the data is entered successfully
