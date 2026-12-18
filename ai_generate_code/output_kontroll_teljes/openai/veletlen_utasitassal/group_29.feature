# Csoport: 29
# Feltetel: veletlen_utasitassal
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

Feature: Spreadsheet and Document Testing

  Background:
    Given I have a sample file

  Scenario Outline: Verify subtotals and TOC functionalities
    When I <action> and <step>
    Then <result>

    Examples:
      | action                        | step                                                                                                         | result                                                                                                 |
      | input data into spreadsheet   | Input data into a range of cells between Column 1000 and Column 1024                                         | The 'Subtotals' dialog appears.                                                                         |
      | click 'Data -) Subtotals'    | Select the area in the sheet that you want to calculate subtotals for                                        | The subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data. |
      | check TOC                     | Open the first page and compare it with MS Word 2003                                                       | TOC in AOO is same as that in MS Word 2003.                                                            |
      | save as DOC                   | Save the document in DOC format                                                                              | Save as successfully.                                                                                   |
      | repeat steps for new file     | Close and reopen new saved DOC file in AOO                                                                   | Same result as corresponding steps                                                                        |
      | check TOC in MS Word 2003     | Reopen the new saved DOC file in MS Word 2003                                                               | TOC displays well, same as original doc file in MS Word 2003.                                          |
      | save as ODT                   | Save the original file as ODT format                                                                         | TOC in AOO is same as that in MS Word 2003.                                                            |

  Scenario Outline: Verify animation effects
    When I <action> with the sample document
    Then <result>
    
    Examples:
      | action                                      | result                                                                                     |
      | check OOXML support for Spin CounterClockwise | It can be opened successfully and displays same between MS PowerPoint and AOO Impress.   |
      | check OOXML support for Float in direction     | It can be opened successfully and displays same between MS PowerPoint and AOO Impress.   |

  Scenario Outline: Test functionality of filters and charts
    When I <action> and <step>
    Then <result>

    Examples:
      | action                                | step                                                                                                              | result                                                                                           |
      | create spreadsheet document            | Input a list of numbers in a column and a label in the first cell of the data range                             | A small icon button is added at the top right corner of the first cell of the list.            |
      | insert chart                           | Select main menu 'Insert -) Chart'                                                                               | Chart is created successfully.                                                                    |
      | apply Auto Filter                      | Click the menu 'Data -) Filter -) Auto Filter'                                                                  | Only row that specific data in it is shown and only specific data object in chart is shown.    |

  Scenario: Verify context menu for drawing objects
    Given I have created a chart with a drawing object
    When I select the drawing object and right-click 
    Then the context menu is displayed

    And I select Text Object Properties
    Then the text object properties popup is shown

    And I make changes and click OK
    Then the changes will be applied to the shape correctly

    And I select Position and Size
    Then the position and size dialog is displayed

    And I make changes and click OK
    Then the changes will be applied to the shape correctly

  Scenario Outline: Create instant filter with VLOOK formula
    When I create a new spreadsheet document and input data in range A1:C24
    Then the data is displayed correctly

    Examples:
      | Month | Sales | Jan |
      | 1200  | Jan   |     |
      | 1500  | Jan   |     |
      | 1800  | Jan   |     |

  Scenario Outline: Verify TOC with one entry
    When I check the TOC in the first page
    Then <result>

    Examples:
      | result                                                                   |
      | TOC in AOO is same as that in MS Word 2003.                            |
      | Save as successfully.                                                    |
      | Same result as corresponding steps.                                      |
