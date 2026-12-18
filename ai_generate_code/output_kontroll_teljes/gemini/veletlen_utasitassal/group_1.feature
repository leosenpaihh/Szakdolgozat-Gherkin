# Csoport: 1
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-1837_Animation-Emphasis-Basic-Desaturate_Effect.html
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html
# Teszt: AOOTest-682_AutoFit_-_Column.html
# Teszt: AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html
# Teszt: AOOTest-1804_Character_scale.html
# Teszt: AOOTest-1941_Animation-Extrance-Shape_In_Direction_Box_Shape_Effect.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-1995_Animation-Extrance-Zoom_Effect.html
# Teszt: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
# Teszt: AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html
# Teszt: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
# Teszt: AOOTest-1791_TextShrinkToFit.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-1773_Fill.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-1808_Font_effect.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-1831_Column_with_SmartArt.html
# Teszt: AOOTest-1819_Animation-Emphasis-Basic-Blast_Effect.html
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-1770_Border.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: Apache OpenOffice Functionality Testing

  Scenario: TC Field TOC entry verification
    Given I have a sample document with TC fields
    When I start AOO and open the sample file
    Then the TOC in AOO should be same as that in MS Word 2003
    When I save it as DOC format
    And I close and reopen the new saved DOC file in AOO
    Then the result should match MS Word 2003
    And reopening the DOC file in MS Word 2003 should display correctly
    When I open original sample file in AOO writer
    And I save it as ODT format and reopen it in AOO
    Then the TOC in AOO should be same as that in MS Word 2003

  Scenario Outline: Verify OOXML Animation Support
    Given I have the sample document <filename>
    When I open it in MS PowerPoint 2007 and play it
    And I open it in AOO
    And I play it by main menu
    Then it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | filename |
      | FFCMS2007FFCSD_Animation_Desaturate0010.pptx |
      | FFCMS2007FFCSD_Animation_Box0010.pptx |
      | FFCMS2007FFCSD_Animation_FadedZoom0010.pptx |
      | FFCMS2007FFCSD_Animation_Blast0010.pptx |

  Scenario: Subtotals with page break
    Given I create a spreadsheet document
    When I input data from row 1048560 to 1048570
    And I click Data Subtotals
    And I select grouping and subtotal columns
    And I select Page break between groups in the Option tab
    Then the subtotal result displays in hierarchy with blue page break lines

  Scenario: Pure text shadow persistence
    Given I open AOO
    When I create a new writer document and input text with shadow
    And I save to odt and reopen to check the shadow setting
    And I save to doc and reopen to check the shadow setting
    Then the shadow setting remains the same

  Scenario: AutoText shortcut insertion
    Given I create a new text document
    When I input ELE1 and press F3
    Then the auto text is inserted
    When I use Ctrl+F3 to open Auto Text dialog and insert entry by shortcut
    Then the auto text is inserted
    When I modify an entry shortcut and insert it by the new shortcut
    Then the auto text is inserted

  Scenario: List style and paragraph style import/export
    Given I launch Apache OpenOffice and create a writer document
    When I select Numbering list 2 style in the styles list
    And I modify the style to set a paragraph style as Heading 1
    And I apply Heading 1 to text
    And I save to odt and reopen it
    Then the text displays with the same effect

  Scenario: Table Autofit columns
    Given I create a new text document with a table
    When I change column width and select Table AutoFit Optimal Column Width
    Then the column width matches contents
    When I perform Undo/Redo
    Then the operations are successful
    When I select Table AutoFit Distribute Columns Evenly
    Then the columns are adjusted to match the widest column

  Scenario: Sort lists preferences
    Given I launch the application and create a spreadsheet document
    When I input data and use Tools Options Sort Lists to copy a list
    And I select an item in Sort by and choose Ascending
    Then data is sorted by the selected item
    When I perform Undo and Redo
    Then it works correctly
    When I save and reopen the document
    Then the sort order is preserved

  Scenario Outline: Verify OOXML Character and Cell Style Support
    Given I have the sample document <filename>
    When I open it in the source application and then in AOO
    Then it displays the same in AOO as in the source application

    Examples:
      | filename |
      | FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx |
      | MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx |
      | FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx |
      | MS2007FFCSC_CellStyle_Fill.xlsx |
      | MS2007FFCSC_CellStyle_Border.xlsx |

  Scenario: Writer 2D Chart Wall Transparency
    Given I create a new text document with a 2D chart
    When I double click to trigger the Chart Wall dialogue
    And I change transparency, gradient, hatching, and bitmap settings
    And I click OK
    Then the changes are applied correctly
    When I use Undo/Redo
    Then the changes are reverted and reapplied correctly

  Scenario: Drag and move data for charts
    Given I create a spreadsheet document with data and a chart
    When I drag and move rows/columns into, inside, or outside the data range
    Then the chart is updated correctly

  Scenario: Subtotals recalculation on row deletion
    Given I create a spreadsheet document with subtotal data
    When I click Data Subtotals and apply groupings
    And I delete rows of source data
    Then the subtotal results are recalculated and refreshed automatically
    When I perform Undo and Redo
    Then it works correctly

  Scenario: Illustration Index creation
    Given I create a new text document with several graphics and captions
    When I select Insert Indexes and Tables
    And I select Illustration Index from Type combo box
    Then the index table is inserted correctly

  Scenario: Chart type and 3D settings
    Given I create a spreadsheet document with data and a chart
    When I change the chart type to Column Stacked and Percent Stacked
    Then the chart updates
    When I enable 3D look and change shape to Box, Cylinder, Cone, and Pyramid
    Then the chart updates accordingly

  Scenario: Chart context menu drawing objects
    Given I create a chart in a spreadsheet document
    When I insert a drawing object and add text
    And I right click and select Description or Name
    Then the dialog pops up and the value is added correctly

  Scenario: Cell format numbers and language
    Given I create a new spreadsheet
    When I input a decimal and activate Format Cells Numbers tab
    And I change category and language
    And I select specific formats
    And I click OK
    Then the format is applied correctly
    When I perform Undo/Redo
    Then operations are successful

  Scenario: Nested table conversion
    Given I create a table with an inner table in a text document
    When I focus the inner table and select Table Convert Table to Text
    Then the table is converted to text successfully
    When I perform Undo/Redo
    Then the operations are successful

  Scenario: Table Number Format Currency
    Given I create a table with numbers
    When I click Table Number Format and set to Currency
    Then the format is updated
    When I copy the cell and paste it
    Then the format is preserved
    When I perform Undo/Redo
    Then the operations are successful
