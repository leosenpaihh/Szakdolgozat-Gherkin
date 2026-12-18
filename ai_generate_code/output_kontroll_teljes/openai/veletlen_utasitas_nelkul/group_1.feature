# Csoport: 1
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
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

Feature: Document Testing

  Scenario: Verify TC field entry shown in TOC is the same as that in MS Word 2003
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully
    Given Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully
    Given Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Check OOXML support with feature Desaturate Basic Emphasis Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_Desaturate0010.pptx from svn in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    Given Open it in AOO
    Then It can be opened successfully
    Given Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Create a spreadsheet document and calculate subtotals
    Given Create a spreadsheet document
    When Input data into a range of cells from row 1048560 to 1048570
    And Click 'Data-) Subtotals'
    Then The 'Subtotals' dialog appears
    When In the 'Group By' box, select the column that you want to add the subtotals to
    And In the 'Calculate subtotals for' box, select the check boxes for the columns containing the values that you want to subtotal
    And In the 'Use function' box, select the function that you want to use to calculate the subtotals
    And Click 'Option' tab page, and select 'Page break between groups' check box
    And Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the group options

  Scenario: Test pure text shadow setting
    Given Open AOO
    When New a writer document
    Then New successfully
    Given Input some text, and set shadow
    Then Setting successfully
    Given Save to odt, close and reopen to check the shadow setting
    Then Same with setting in step 2
    Given Save to doc, close and reopen to check the shadow setting
    Then Same with setting in step 2

  Scenario: Insert AutoText by Shortcut
    Given New a Text Document
    When Input ELE1, press F3
    Then The auto text is inserted to the document
    Given Ctrl+F3 open the Auto Text dialog
    When Check other entries shortcut, and try to insert Auto Text by Shortcut
    Then The auto text is inserted to the document
    Given Modify an entry Shortcut, insert it by new shortcut
    Then The auto text is inserted to the document

  Scenario: Verify that the list style of added paragraph style can be imported in AOO
    Given Launch Apache OpenOffice, new a writer document
    When Input some text
    And Enable "styles list" dialog by "F11", and select "Numbering style" in style type list box
    Then Many styles will be shown in the style box
    Given Select "Numbering list 2" style
    When Click "Modify..." button in the style box
    Then The "Subtotals" dialog appears
    Given Select one paragraph style as "Heading 1" and click "OK" button to close the dialog
    Then The "heading 1" is set successfully

  Scenario: Adjust column width using AutoFit
    Given New a Text Document
    When Create a table, input some data in cells
    And Change column width, select menu Table-)AutoFit-)Optimal Column Width
    Then The column width is adjusted to match the contents of the cell
    Given Undo/Redo
    Then Successfully
    Given Select menu Table-)AutoFit-)Distribute Columns Evenly
    Then Adjusts the width of the selected columns correctly

  Scenario: Create an Illustration Index
    Given New a Text Document
    When Insert a graphic, change its name pic1, and add caption, c_pic1
    And Do step 2 to insert other graphics
    Given Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab
    Then Indexes and Tables dialog pops up

  Scenario: Check OOXML support with feature Character scale
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    Given Check the following character styles
    Then It displays same between MS Word and AOO Writer

  Scenario: Check OOXML support with feature Zoom Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_FadedZoom0010.pptx in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    Given Open it in AOO
    Then It can be opened successfully

  Scenario: Create a 2D Chart and modify it
    Given New a Text Document
    When Insert-)Object-)Chart and create 2D chart
    Then Chart is created successfully
    Given Go to Area tab and select color from drop down combo box from Fill
    When Change transparency
    Then Verify the changes apply correctly

  Scenario: Verify font effect support in AOO
    Given Open the sample documents from svn in MS Word 2007
    When Open them in AOO
    Then It can be opened successfully
    Given Check the following character styles
    Then It displays same between MS Word and AOO Writer

  Scenario: Test context menu can work well when select Drawing Object
    Given New a sc document, input some data and create a chart
    When Add chart title and other elements
    And Insert a drawing object in Chart area
    Given Select the inserted drawing object and right click Mouse
    Then Pop Up context menu
    When Select Description
    And Input some data and click OK
    Then Description is added correctly

  Scenario: Verify text shrink to fit in Cell Style
    Given Open the sample document MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    Given Check the Cell A1, B1, C1's text
    Then It displays same between MS Excel and AOO Calc

  Scenario: Verify border in Cell Style
    Given Open the sample document MS2007FFCSC_CellStyle_Border.xlsx in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    Given Check the following border attributes
    Then It displays same between MS Excel and AOO Calc

  Scenario: Apply number format as Currency
    Given New a Text Document
    When Create a table and input some numbers in cells
    And Click 'Table-)Number Format...'
    Then Number Format dialog pops up
    Given Change Category to 'Currency' and select one Format
    When Click OK button
    Then The number format should change as setting in dialog

  Scenario: Recalculate and refresh subtotal results after data rows deleted
    Given Launch application and create a new spreadsheet document
    When Insert some data for Subtotals
    Then Select the cell range that you want to calculate subtotals for
    Given Check the results of subtotals after deleting rows
    Then The results will be recalculated and refreshed automatically
