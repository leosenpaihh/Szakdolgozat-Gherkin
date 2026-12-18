# Csoport: 13
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-1773_Fill.html
# Teszt: AOOTest-1829_Column_with_chart.html
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-1965_Footnotes_Endnotes_FootnotesPosition.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html
# Teszt: AOOTest-363_Data-Subtotals_Function_Sum.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Animation and Installation Tests

  Background:
    Given there is an apache.org account to access sample documents

  Scenario Outline: Check OOXML support for animations in AOO
    Given the sample document "<sample_document>" is opened in "<software>"
    When it is played by main menu or press F5
    Then the display is the same between "<software>" and AOO 

    Examples:
      | sample_document                                       | software                |
      | FFCMS2007FFCSD_Animation_Lighten0010.pptx           | MS PowerPoint 2007     |
      | FFCMS2007FFCSD_Animation_10.pptx                     | MS PowerPoint 2007     |

  Scenario Outline: Install AOO on <operating_system>
    Given I download the Apache OpenOffice file
    When I launch the unpacking and installation program
    Then the Installation Preparation window is displayed
    And I proceed to unpack files
    And I complete the Customer Information form
    And I select a setup type
    And I begin the installation process
    And the Installation Wizard Completed window is displayed
    When I launch AOO
    Then AOO is launched successfully

    Examples:
      | operating_system |
      | Windows          |
      | Linux            |

  Scenario: Upgrade install AOO on Windows
    Given there are older product versions installed
    When I uninstall or keep the older version while installing 4.x
    Then the installation process completes successfully
    And AOO is launched

  Scenario: Adjust chart type to smooth lines
    Given I create a spreadsheet document with data
    When I insert a chart and edit it
    Then the chart type can be changed
    And smooth lines properties can be adjusted

  Scenario: Calculate subtotals with Average function
    Given I create a new spreadsheet document with data
    When I calculate subtotals
    Then the subtotal result should correctly display in hierarchy
    And there is a formula =SUBTOTAL(1,...)

  Scenario: Launch AOO and check TOC update
    Given I input two paragraphs with headings
    When I insert an index/table and update it
    Then the TOC updates correctly

  Scenario: Calculate subtotals with Max function
    Given I create a new spreadsheet document with data
    When I calculate subtotals using Max
    Then the subtotal result should display correctly

  Scenario: Customize chart wall without changes
    Given I create a 2D chart
    When I change the transparency settings and select cancel
    Then no changes are applied

  Scenario: Check OOXML support with fill in Cell Style in AOO
    Given the sample document MS2007FFCSC_CellStyle_Fill.xlsx is opened
    Then the fill attributes should display the same in AOO Calc

  Scenario: Check OOXML support with character styles in AOO
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened
    Then the character styles should display the same in AOO Writer

  Scenario: Check functionality of TOC with customer file
    Given I open a customer sample file
    When I check the TOC
    Then it should match with MS Word 2003

  Scenario: Check functionality of Footnotes and Endnotes
    Given I open a sample document with footnotes
    When I check the display against MS Word
    Then it should match

  Scenario: Sort data by multiple criteria
    Given I create a new spreadsheet document with data
    When I sort the data
    Then the data should be sorted correctly by selected criteria

  Scenario: Create a column chart and modify styles
    Given I create a spreadsheet document with data
    When I create a column chart and change its type to 3D
    Then the chart type should reflect the new choices

  Scenario: Insert Illustration Index in document
    Given I create a text document with graphics
    When I insert multiple Illustration Index tables
    Then each table should be inserted correctly

  Scenario: Handle lack of selected columns for subtotals
    Given I create a new spreadsheet document with data
    When I try to calculate subtotals without selected columns
    Then no subtotal result should be displayed

  Scenario: Check random edit modes on valid cells
    When I select cells and enter edit mode
    Then the cells in sheet1 are editable as expected

  Scenario: Test context menu for data series in charts
    Given I create a chart and add data series
    When I access the context menu
    Then I can format data series and settings should apply correctly
