# Csoport: 29
# Feltetel: veletlen_utasitassal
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

Feature: Apache OpenOffice Functionality Testing

  Scenario: Subtotaling with page breaks in spreadsheet
    Given I create a spreadsheet document
    And I input data into columns "ALM" through "AMJ" including labels
    And I select the data range
    When I click "Data" then "Subtotals"
    And I group by the desired column
    And I select columns for subtotal calculation
    And I select the "Use function"
    And I click the "Option" tab and select "Page break between groups"
    And I click "OK"
    Then the subtotal result is displayed in hierarchy with a blue page break line after each group

  Scenario Outline: Verify TOC compatibility and styles
    Given I download the sample file locally
    And I start AOO and open the sample file
    Then the TOC in AOO matches the original document in <Application>
    When I save the file as "DOC" format
    And I close and reopen the saved "DOC" file in AOO
    Then the TOC remains consistent with previous steps
    And I open the saved "DOC" file in <Application>
    Then the TOC displays correctly
    When I open the original sample file in AOO writer
    And I save it as "ODT" format
    And I close and reopen the saved "ODT" file in AOO
    Then the TOC in AOO matches the original document

    Examples:
      | Application    |
      | MS Word 2003   |
      | MS Word 2010   |

  Scenario: Verify TOC with single entry
    Given I download the sample file locally
    And I start AOO and open the sample file
    Then the TOC in AOO is same as that in MS Word 2003
    When I save it as "DOC" format
    And I close and reopen the new saved "DOC" file in AOO
    Then it shows the same result as corresponding steps
    And I reopen the new saved "DOC" file in MS Word 2003
    Then the TOC displays well as in original doc file
    When I open original sample file in AOO writer
    And I save it as "ODT" format
    And I close and reopen the new saved "ODT" file in AOO
    Then the TOC in AOO is same as that in MS Word 2003

  Scenario Outline: Verify PowerPoint animation support
    Given I have the sample document "<Document>"
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open it in AOO
    And I play it by main menu or F5
    Then the animation effect displays the same between MS PowerPoint and AOO Impress

    Examples:
      | Document                                |
      | FFCMS2007FFCSD_Animation_Spin0080.pptx  |
      | FFCMS2007FFCSD_Animation_Ascend0010.pptx|

  Scenario: Auto Filter with chart in spreadsheet
    Given I create a spreadsheet document
    And I input a list of numbers and labels
    When I select the data range and insert a chart
    Then a chart is created successfully
    When I select the data range again
    And I click "Data" then "Filter" then "Auto Filter"
    Then a small icon button appears at the top right of the first cell
    When I click the icon and select a specific data item
    Then only the row with that data is shown and the chart reflects the selection

  Scenario: Drawing object context menu in chart
    Given I create a new spreadsheet document with data and a chart
    And I add chart title, grid, and data series
    When I create a drawing object in a drawing document and copy it into the chart
    Then the chart object is pasted correctly
    When I select the drawing object and right click
    Then the context menu appears
    When I select "Text Object Properties"
    Then the text object properties dialog appears
    And I apply changes and click "OK"
    When I select "Position and Size"
    Then the position and size dialog appears
    And I apply changes and click "OK"

  Scenario: Create spreadsheet with VLOOKUP formula data
    Given I create a new spreadsheet document
    When I input data into range A1:C24
    Then the document contains month and sales data
