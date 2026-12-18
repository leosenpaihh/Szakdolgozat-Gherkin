# Csoport: 29
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-1880_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html

Feature: Spreadsheet Subtotaling with Page Breaks
  Scenario: Create subtotals with page breaks between groups
    Given I create a spreadsheet document
    And I input data into a range of cells between column 1000 and 1024
    And I select the area in the sheet that I want to calculate subtotals for
    When I click "Data - Subtotals"
    And I select the group column in the "Group By" box
    And I select the check boxes for the columns to subtotal
    And I select the function to use
    And I click the "Option" tab page
    And I select the "Page break between groups" check box
    And I click "OK"
    Then the subtotal result is displayed in hierarchy
    And a blue page break line is inserted after each group of subtotaled data

Feature: Table of Contents Custom Style Compatibility
  Scenario: Verify Custom TOC styles compatibility with MS Word 2003
    Given I download the sample file locally
    And I start AOO and open the sample file
    When I check the TOC in the first page
    Then the TOC in AOO matches the TOC in MS Word 2003
    When I save it as DOC format
    And I close and reopen the new saved DOC file in AOO
    Then the results match the original document
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays correctly as in the original document
    When I open the original sample file in AOO writer
    And I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO matches the TOC in MS Word 2003

Feature: Table of Contents Compatibility with MS Word 2010
  Scenario: Verify TOC compatibility with MS Word 2010
    Given I download the sample file locally
    And I start AOO and open the sample file
    When I check the TOC in the first page
    Then the TOC in AOO matches the TOC in MS Word 2010
    When I save it as DOC format
    And I close and reopen the new saved DOC file in AOO
    Then the results match the original document
    When I reopen the new saved DOC file in MS Word 2010
    Then the TOC displays correctly as in the original document
    When I open the original sample file in AOO writer
    And I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO matches the TOC in MS Word 2003

Feature: Animation Effect Support
  Scenario: Verify Spin CounterClockwise animation effect
    Given I need an apache.org account to get the sample document
    When I open the sample document in MS PowerPoint 2007 and play the animation
    And I open it in AOO
    And I play the animation by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Spreadsheet Auto Filter with Chart
  Scenario: Filter data linked to a chart
    Given I create a spreadsheet document
    And I input a list of numbers in a column with a label in the first cell
    And I select the data range
    When I select "Insert - Chart"
    Then the chart is created successfully
    When I select the data range again
    And I click "Data - Filter - Auto Filter"
    Then a small icon button is added at the top right corner of the first cell
    When I click the icon button and select specific data
    Then only the row with that specific data is shown
    And only the corresponding data object in the chart is shown

Feature: Chart Context Menu
  Scenario: Modify chart drawing object properties
    Given I create a spreadsheet document with data and a chart
    And I add chart elements including title and grid
    And I create a drawing object in an SD document and copy it to the chart
    When I select the inserted drawing object and right click
    And I select "Text Object Properties"
    And I make changes and click "OK"
    Then the changes are applied to the shape correctly
    When I select "Position and Size"
    And I make changes and click "OK"
    Then the changes are applied to the shape correctly

Feature: TOC with Single Entry
  Scenario: Verify TOC with only one entry compatibility
    Given I download the sample file locally
    And I start AOO and open the sample file
    When I check the TOC in the first page
    Then the TOC in AOO matches the TOC in MS Word 2003
    When I save it as DOC format
    And I close and reopen the new saved DOC file in AOO
    Then the results match the original document
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays correctly as in the original document
    When I open the original sample file in AOO writer
    And I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO matches the TOC in MS Word 2003

Feature: Spreadsheet VLOOKUP Filter
  Scenario: Create an instant filter with VLOOKUP
    Given I create a new spreadsheet document
    When I input the data in range A1:C24
    Then the data is populated correctly

Feature: Animation Effect Entrance
  Scenario: Verify Float in Float Up animation effect
    Given I need an apache.org account to get the sample document
    When I open the sample document in MS PowerPoint 2007 and play the animation
    And I open it in AOO
    And I play the animation by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
