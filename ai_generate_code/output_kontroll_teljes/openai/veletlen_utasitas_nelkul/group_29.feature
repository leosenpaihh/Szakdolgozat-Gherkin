# Csoport: 29
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-1880_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html

Feature: Spreadsheet and Document Functionality

  Background: 
    Given the user has access to the necessary software

  Scenario: Create a spreadsheet document with subtotals
    Given input data into a range of cells between Column 1000 and Column 1024
    When clicking 'Data' -> 'Subtotals'
    Then the 'Subtotals' dialog appears
    And in the 'Group By' box, select the column to add subtotals
    And in the 'Calculate subtotals for' box, select check boxes for columns containing values
    And in the 'Use function' box, select a function to calculate subtotals
    And click the 'Option' tab page and select 'Page break between groups'
    And click 'OK' button
    Then the subtotal result is displayed in hierarchy and a blue page break line is inserted after each group of subtotaled data

  Scenario: Verify custom TOC styles with MS Word 2003
    Given the user has downloaded the sample file
    When starting AOO and opening the sample file
    Then the sample file was opened successfully
    And check the TOC in the first page against MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When saving it as DOC format
    Then save as successfully
    When closing the newly saved DOC file and repeating steps for the new saved DOC file
    Then the same result as corresponding steps
    When reopening the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as the original doc file
    When opening the original sample file in AOO writer
    Then the sample file was opened successfully
    When saving it as ODT format and reopening the new saved ODT file
    Then the TOC in AOO is the same as that in MS Word 2003

  Scenario: Check TOC compatibility with MS Word 2010
    Given the user has downloaded the sample file
    When starting AOO and opening the sample file
    Then the sample file was opened successfully
    And check the TOC in the first page against MS Word 2010
    Then the TOC in AOO is the same as that in MS Word 2010
    When saving it as DOC format
    Then save as successfully
    When closing the newly saved DOC file and repeating steps for the new saved DOC file
    Then the same result as corresponding steps
    When reopening the new saved DOC file in MS Word 2010
    Then the TOC displays well, same as the original doc file
    When opening the original sample file in AOO writer
    Then the sample file was opened successfully
    When saving it as ODT format and reopening the new saved ODT file
    Then the TOC in AOO is the same as that in MS Word 2003

  Scenario: Check OOXML support for Spin CounterClockwise animation
    Given the user needs an Apache.org account to get the sample document
    When opening the sample document in MS PowerPoint 2007
    And playing it by main menu 
    Then the animation effect is displayed
    When opening it in AOO
    Then it can be opened successfully
    When playing it by main menu
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Create a chart and apply Auto Filter in a spreadsheet
    Given input a list of numbers in a column with a label in the first cell
    When selecting all of them
    And selecting main menu 'Insert' -> 'Chart'
    Then the chart is created successfully
    When selecting all data range again
    And clicking the menu 'Data' -> 'Filter' -> 'Auto Filter'
    Then a small icon button is added at the top right corner of the first cell
    When clicking the icon button and selecting a specific data in the popped list box
    Then only the row with specific data is shown and only the specific data object in the chart is shown

  Scenario: Test context menu for drawing object in chart
    Given the user inputs some data and creates a chart
    When adding chart title, grid, and data series
    And creating a drawing object in a new SD document and pasting it to the chart
    Then the chart is pasted correctly 
    When selecting the inserted drawing object and right clicking
    Then the context menu pops up
    When selecting Text Object Properties 
    Then the text object properties popup appears
    When making changes and clicking OK
    Then changes are applied to the shape correctly
    When repeating for Position and Size
    Then the position and size dialog pops up

  Scenario: Verify TOC with only one entry
    Given the user has downloaded the sample file
    When starting AOO and opening the sample file
    Then the sample file was opened successfully
    And check the TOC in the first page against MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When saving it as DOC format
    Then save as successfully
    When closing the newly saved DOC file and repeating steps for the new saved DOC file
    Then the same result as corresponding steps
    When reopening the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as the original doc file
    When opening the original sample file in AOO writer
    Then the sample file was opened successfully
    When saving it as ODT format and reopening the new saved ODT file
    Then the TOC in AOO is the same as that in MS Word 2003

  Scenario: Create an instant filter with VLOOKUP formula
    Given create a new spreadsheet document
    When input data in range A1:C24
    Then the data contains month and sales
