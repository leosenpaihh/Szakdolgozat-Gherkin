# Csoport: 6
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-1940_Animation-Extrance-Bounce_Effect.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-1902_Comments_macro.html
# Teszt: AOOTest-1951_Animation-Extrance-Shape_Out_Direction_Box_Shape_Effect.html
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html
# Teszt: AOOTest-1822_Animation-Emphasis-Basic-Fill_Color_Effect.html
# Teszt: AOOTest-346_Sort_Options_Language.html
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html
# Teszt: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
# Teszt: AOOTest-1944_Cross_reference_endnote.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html
# Teszt: AOOTest-92_Table-Row_Height.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html
# Teszt: AOOTest-95_Table-Border.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-246_Graphic_Bullet-indent.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-1881_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Two_Spins_Amount_Effect.html

Feature: Spreadsheet Data Validity - Date Criterion
  Scenario Outline: Validate date ranges in spreadsheet
    Given I have a spreadsheet with a selected cell range
    When I configure validity criteria with "Date" allow type
    And I set the range to "<RangeType>"
    And I enter date "<DateValue>" in the range
    Then I verify if the input is "<ExpectedResult>"

    Examples:
      | RangeType    | DateValue | ExpectedResult |
      | greater than | 02/01/08  | Accepted       |
      | greater than | 01/02/08  | Accepted       |
      | greater than | 01/01/08  | Rejected       |
      | greater than | 12/31/07  | Rejected       |

Feature: Data Subtotals
  Scenario: Calculate subtotals with count function
    Given I have a spreadsheet with data for subtotals
    When I select the data range
    And I open the Subtotals dialog
    And I group by the first column
    And I calculate subtotals for the selected columns
    And I select the function "Count(numbers only)"
    And I click OK
    Then the subtotal result is displayed in hierarchy
    And the cell displays the formula "=SUBTOTAL(2,...)"

  Scenario: Calculate subtotals with no column selected
    Given I have a spreadsheet with data for subtotals
    When I open the Subtotals dialog
    And I ensure no columns are selected in "Calculate subtotals for"
    And I click OK
    Then there are no subtotal results
    And the data is sorted by the grouped column
    When I press Ctrl+Z
    Then the undo operation is successful

Feature: Text Outline Effect
  Scenario Outline: Verify text outline effect persistence
    Given I have a new writer document
    When I input text and set the outline effect
    And I save the document as "<Format>"
    And I close and reopen the document
    Then the outline effect is preserved

    Examples:
      | Format |
      | odt    |
      | doc    |

Feature: OOXML Animation Support
  Scenario Outline: Verify animation effects between PowerPoint and AOO Impress
    Given I have a sample document "<SampleFile>"
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open the document in AOO Impress
    And I play the animation
    Then the animation effect is identical in both

    Examples:
      | SampleFile                       |
      | FFCMS2007FFCSD_Animation_Bounce0010.pptx |
      | FFCMS2007FFCSD_Animation_Box0020.pptx    |
      | FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx |
      | FFCMS2007FFCSD_Animation_Spin0090.pptx   |

Feature: Chart Wall Area Settings
  Scenario: Manage Chart Wall properties and undo/redo
    Given I have a 2D chart in a text document
    When I open the Chart Wall dialog
    And I change the Fill to "<FillType>"
    Then the chart background updates
    When I click Undo/Redo
    Then the changes are reverted or applied correctly

    Examples:
      | FillType  |
      | Color     |
      | Gradient  |
      | Hatching  |
      | Bitmap    |

Feature: Comments Macro Support
  Scenario: Check OOXML comments macro in AOO
    Given I have a sample document "FFCMS2007FFCSW_Comments_Macro.docx"
    When I open the document in MS Word 2007
    And I open the document in AOO Writer
    Then the comments and macros display identically in both

Feature: Spreadsheet Sort Options
  Scenario Outline: Verify sorting options and persistence
    Given I have a spreadsheet with data
    When I open the Sort dialog
    And I sort by "<Column>" in "<Order>" order
    Then the data is sorted correctly
    When I save and close the document
    And I reopen the document
    Then the sort settings are maintained

    Examples:
      | Column | Order     |
      | Data   | Ascending |

Feature: Text Blink Effect
  Scenario Outline: Verify text blink effect persistence
    Given I have a new writer document
    When I input text and set the blink effect
    And I save the document as "<Format>"
    And I close and reopen the document
    Then the blink effect is preserved

    Examples:
      | Format |
      | odt    |
      | doc    |

Feature: Table Cell Alignment
  Scenario: Verify text direction in cell properties
    Given AOO is launched with CTL enabled
    When I input text in a cell
    And I open the Alignment tab in Cell Properties
    And I select a text direction
    Then the specific text direction is applied
    When I select multiple cells and change text direction
    Then all selected cells update accordingly

Feature: Pie Chart Creation
  Scenario: Create and save a Pie chart
    Given I have a spreadsheet with data
    When I insert a Pie chart with custom settings
    Then the chart displays correctly
    When I save and reload the document
    Then the chart settings and display are preserved

Feature: Cross Reference Endnote Support
  Scenario: Check cross reference support for OOXML
    Given I have a sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx"
    When I open the document in MS Word 2007
    And I open the document in AOO Writer
    Then the cross reference displays identically in both

Feature: Excel Wildcard Support
  Scenario: Validate COUNTIF with wildcards
    Given I have an Excel file "wildcard_countif.xls"
    When I open the file in AOO
    Then formulas with '*', '?', and '~' work correctly
    When I save the file as an Excel document
    Then the file remains valid when opened in Excel

Feature: Nested Table Operations
  Scenario: Copy column to inner table
    Given I have a table with data
    When I copy a column
    And I paste it into an inner table
    Then the data is pasted truncated to fit the inner table

  Scenario: Convert text to table
    Given I have text separated by delimiters
    When I use Convert Text to Table
    Then the text is converted into a table correctly

Feature: Table Formatting Persistence
  Scenario Outline: Verify table property persistence
    Given I have a writer document with a table
    When I set the "<Property>" to specific values
    And I save the document as "odt"
    And I close and reopen the document
    Then the "<Property>" settings remain unchanged

    Examples:
      | Property     |
      | Row Height   |
      | Table Border |

Feature: Text Position
  Scenario Outline: Verify text position persistence
    Given I have a new writer document
    When I set text position to "<Position>"
    And I save the document as "<Format>"
    And I close and reopen the document
    Then the text position is preserved

    Examples:
      | Position    | Format |
      | Superscript | odt    |
      | Subscript   | doc    |

Feature: Chart Context Menu
  Scenario: Use context menu on data series
    Given I have a chart in a spreadsheet
    When I select a data series and right click
    And I choose Format Data Series
    Then the Data Series dialog appears
    When I apply settings
    Then the settings are applied to the chart

Feature: Validity Shrink Window
  Scenario: Use shrink window for criteria
    Given I have a spreadsheet document
    When I open the Validity dialog
    And I click the Shrink button in the Criteria tab
    And I input a cell range in the shrink window
    And I click OK
    Then the validity criteria work as expected

Feature: Graphic Bullet Persistence
  Scenario: Verify graphic bullet import
    Given I have a sample document with graphic bullets
    When I perform indent operations on bullets
    And I save the document as "odt" and "doc"
    And I reopen the document in AOO
    Then the bullets are displayed correctly

Feature: List Style Level 10
  Scenario: Add paragraph style to list level
    Given I have a writer document
    When I select a numbering list style
    And I modify level 10 to use a paragraph style
    And I save the document as "odt"
    And I reopen the document
    Then the paragraph style is preserved

Feature: Install Apache OpenOffice
  Scenario Outline: Install AOO on OS
    Given I have the AOO installer
    When I run the installation wizard
    And I complete the customer information
    And I select the setup type "<Type>"
    And I click Install
    Then AOO is installed successfully

    Examples:
      | Type     |
      | Typical  |
      | Custom   |
